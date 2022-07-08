From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] go,goBuildModules: bump default go version to 1.18
Date: Fri, 08 Jul 2022 17:41:16 +0000
Message-ID: <179622.c1179225681@nixpkgs.nixlore.dev>
In-Reply-To: <179622@nixpkgs.nixlore.dev>
References: <179622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179622#issuecomment-1179225681
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, everything broke because my store overflowed… This is the script I used, maybe it's helpful for future updates:
```bash
#!/usr/bin/env bash

# Requirements for this to work:
# - Run this on x86_64-linux
# - Have at least one x86_64-darwin builder configured
# - Run this script in your nixpkgs checkout

# Do this before running the script:
# - Bump go, buildGoPackage, buildGoModule in all-packages.nix
# - Remove the overrides to the new version in all-packages.nix (for example `buildGoModule = buildGo1XXModule`)

# Do this after running the script:
# - Commit the changes
# - Somehow handle the packages that were reported as broken by this script
# - Run nixpkgs-review or something for packages that use `go` rather than `buildGoModule` or `buildGoPackage`

set -euo pipefail
export NIX_PATH= # better safe than sorry

echo -e '\e[31mPhase 1: Finding packages that use go modules...\e[0m'
nix-env --option system x86_64-linux -f "${PWD}" -qaP --json --show-trace > pkgs.json
goPkgsWithModules="$(nix eval --raw --impure --expr 'let pkgs = import ./. {}; in pkgs.lib.concatStringsSep "\n" (builtins.filter (x: pkgs.lib.isAttrs (pkgs.lib.attrByPath ((pkgs.lib.splitString "." x) ++ [ "go-modules" ]) "" pkgs)) (builtins.attrNames (builtins.fromJSON (builtins.readFile ./pkgs.json))))')"
echo "Found $(wc -l <<< "${goPkgsWithModules}" || :) packages"

echo -e '\e[31mPhase 2: Fixing module hashes...\e[0m'
broken=()
for package in ${goPkgsWithModules}; do
	echo "Trying to fetch modules of ${package}..."
	if ! out="$(nix-build --expr "(import ./. {}).${package}.go-modules.overrideAttrs (_:{name=\"test\";})" 2>&1)"; then
		if ! grep -q 'hash mismatch in fixed-output derivation' <<< "${out}"; then
			echo "Package seems broken"
			broken+=("${package}")
			continue
		fi
		if ! file="$(nix eval --raw --impure --expr "(builtins.unsafeGetAttrPos \"${package}\" (import ./. {})).file" 2>&1)"; then
			file="$(find pkgs -type f -path "*${package}/default.nix" | head -n1)"
		fi
		if [[ "${file}" = *'pkgs/top-level/all-packages.nix' ]]; then
			file="$(find pkgs -type f -path "*${package}/default.nix" | head -n1)"
		fi
		if ! [[ -f "${file}" ]]; then
			echo "Could not find source file"
			broken+=("${package}")
			continue
		fi

		echo "Fixing module hash in ${file}..."
		correctHash="$(grep got: <<< "${out}" | tail -n1 | awk '{print $2}' | xargs nix hash to-sri)"
		sed -i "s:vendorSha256 = \"[^\"]*\":vendorSha256 = \"${correctHash}\":g" "${file}"
		if git diff --exit-code "${file}" &>/dev/null; then
			echo "Hash was not properly fixed"
			broken+=("${package}")
			continue
		fi
		git add "${file}"
	fi
done
echo "Packages that have broken vendor hashes and cannot be fixed: ${broken[*]}"

echo -e '\e[31mPhase 3: Finding all go packages without modules...\e[0m'
goPkgsWithoutModules="$(nix eval --raw --impure --expr 'let pkgs = import ./. {}; in pkgs.lib.concatStringsSep "\n" (builtins.filter (x: pkgs.lib.hasAttrByPath ((pkgs.lib.splitString "." x) ++ [ "goPackagePath" ]) pkgs) (builtins.attrNames (builtins.fromJSON (builtins.readFile ./pkgs.json))))')"
echo "Found $(wc -l <<< "${goPkgsWithoutModules}" || :) packages"

echo -e '\e[31mPhase 4: Building on x86_64-linux...\e[0m'
broken2=()
for package in ${goPkgsWithModules} ${goPkgsWithoutModules}; do
	# shellcheck disable=SC2076
	if [[ " ${broken[*]} " =~ " ${package} " ]]; then
		echo "Skipping ${package} as it's already broken"
		continue
	fi

	echo "Trying to build ${package}..."
	if ! nix-build -A "${package}" &>/dev/null; then
		echo "Failed"
		broken2+=("${package}")
	fi
done
echo "Packages that do not build on x86_64-linux: ${broken2[*]}"

echo -e '\e[31mPhase 5: Finding Darwin packages...\e[0m'
nix-env --option system x86_64-darwin -f "${PWD}" -qaP --json --show-trace > pkgs.json
darwinPkgs="$(nix eval --raw --impure --expr 'let pkgs = import ./. {}; in pkgs.lib.concatStringsSep "\n" (builtins.filter (x: pkgs.lib.isAttrs (pkgs.lib.attrByPath ((pkgs.lib.splitString "." x) ++ [ "go-modules" ]) "" pkgs)) (builtins.attrNames (builtins.fromJSON (builtins.readFile ./darwin-pkgs.json))))')"
echo "Found $(wc -l <<< "${darwinPkgs}" || :) packages"

echo -e '\e[31mPhase 6: Trying to build on x86_64-darwin...\e[0m'
broken3=()
for package in ${goPkgsWithModules} ${goPkgsWithoutModules}; do
	# shellcheck disable=SC2076
	if [[ " ${broken[*]} " =~ " ${package} " ]]; then
		echo "Skipping ${package} as the module hash is not fixable"
		continue
	fi
	# shellcheck disable=SC2076
	if [[ " ${broken2[*]} " =~ " ${package} " ]]; then
		echo "Skipping ${package} as it's already broken on Linux"
		continue
	fi
	# shellcheck disable=SC2076
	if ! [[ " ${darwinPkgs[*]} " =~ " ${package} " ]]; then
		echo "Skipping ${package} as it's not supported on Darwin"
		continue
	fi

	if ! nix-build -A "${package}" &>/dev/null; then
		echo "Failed"
		broken3+=("${package}")
	fi
done
echo "Packages that do not build on x86_64-darwin: ${broken3[*]}"
```
