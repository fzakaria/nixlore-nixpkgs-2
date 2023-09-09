From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bootstrapFiles` should be updated periodically to avoid arcane bugs in stale binaries
Date: Sat, 09 Sep 2023 01:18:21 +0000
Message-ID: <253713.c1712373087@nixpkgs.nixlore.dev>
In-Reply-To: <253713@nixpkgs.nixlore.dev>
References: <253713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253713#issuecomment-1712373087
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovesegfault

I have created this script for you to hopefully help you update the bootstrap files.
```sh
#!/usr/bin/env bash

# before running git check out the latest eval revision here https://hydra.nixos.org/jobset/nixpkgs/cross-trunk
# hydra-check only checks the newest evaluation

crossSystems=()
mapfile -t crossSystems < <(nix eval --impure --expr 'let rel-cross = (import ./pkgs/top-level/release-cross.nix {}).bootstrapTools; in builtins.attrNames rel-cross' --json | jq '.[]' --raw-output)

whatToGet=(bootstrapFiles.bootstrapTools bootstrapFiles.busybox)

for system in "${crossSystems[@]}"; do
    echo ""
    echo "$system"
    for what in "${whatToGet[@]}"; do
        if nix run "github:nix-community/hydra-check" -- --arch "" --jobset "nixpkgs/cross-trunk" "bootstrapTools.${system}.${what}" 1>/dev/null; then
            echo -n "${what}:"
            output=$(nix build --quiet --no-link --json -f pkgs/top-level/release-cross.nix "bootstrapTools.${system}.${what}" | jq '.[] | .outputs | .out' --raw-output)
            sha256sum "$output"
        else
            echo "${what} for ${system} did not build in this evaluation and may have to be built manually"
            echo "\$ nix build --quiet --no-link --json -f pkgs/top-level/release-cross.nix \"bootstrapTools.${system}.${what}\" | jq '.[] | .outputs | .out' --raw-output"
            echo ""
        fi
    done
done

```
in https://github.com/NixOS/nixpkgs/pull/151399#issuecomment-1004268585 you asked for the `sha256sum` of all the on-server components, however shouldn't it be okay to directly upload the packages from `bootstrapFiles`
https://github.com/NixOS/nixpkgs/blob/e009fad56f56b517f51768e2f3eec5c66d507d52/pkgs/stdenv/linux/make-bootstrap-tools.nix#L230-L233

Please join https://matrix.to/#/#stdenv:nixos.org so we can figure out a way to make the process more convenient for you.
