From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Wed, 06 Dec 2023 21:21:43 +0000
Message-ID: <256324.c1843710427@nixpkgs.nixlore.dev>
In-Reply-To: <256324@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#issuecomment-1843710427
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nix-diff` idea might not work out, the diffs mostly consist of `__structuredAttrs` 🙃

EDIT:

I checked out the merge-base (`git merge-base origin/master HEAD | xargs git worktree add ../nixpkgs-ref`), enabled `__structuredAttrs`, and then compared the `__json`s in the `drv`s as follows:
```
with import <nixpkgs> { };

rec {
  show-structured-attrs = writeScriptBin "show-structured-attrs" ''
    ${lib.getExe nix} derivation show $1 | ${lib.getExe jq} --raw-output '.[].env.__json' | ${lib.getExe jq}
  '';
  diff-structured-attrs = writeScriptBin "diff-structured-attrs" ''
    wd="$(mktemp -d)"
    wdCleanup() {
      rm -rf -- "$wd"
    }
    trap wdCleanup EXIT
    ${lib.getExe show-structured-attrs} "$1" > "$wd/a"
    ${lib.getExe show-structured-attrs} "$2" > "$wd/b"
    ${lib.getExe difftastic} "$wd/a" "$wd/b"
  '';
}
```
```bash
❯ A="$(nix path-info --derivation -f ../nixpkgs-ref --arg config '{ cudaSupport = true; cudaCapabilities = [ "8.6" ]; enableForwardCompat = false; allowUnfree = true; }' -L cudaPackages.cuda_nvcc)"
❯ B="$(nix path-info --derivation -f ./. --arg config '{ cudaSupport = true; cudaCapabilities = [ "8.6" ]; enableForwardCompat = false; allowUnfree = true; }' -L cudaPackages.cuda_nvcc)"
❯ diff-structured-attrs "$A" "$B"
```
Output (lost the colors): https://gist.github.com/SomeoneSerge/9e1828d907297780cd34817039108403

EDIT2: difftastic's stdout looks weird, here's git diff instead: https://gist.github.com/SomeoneSerge/3ab6cd762fc2cbf46d2bb9542627e719
