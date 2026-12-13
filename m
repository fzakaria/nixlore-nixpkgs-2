From: "aisamu" <aisamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] setJavaClassPath: don't set empty CLASSPATH
Date: Sun, 13 Dec 2026 17:04:51 +0000
Message-ID: <601930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601930
X-GitHub-Login: aisamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

When there are no JARs to add, `setJavaClassPath` still marks `CLASSPATH` for export.
In Bash, that alone doesn't assign it a value.
However, when `nix develop` reconstructs the build environment, we end up with `CLASSPATH=''` instead of an unset `CLASSPATH`.
As a side-effect, `CLASSPATH` is no longer considered unset by operators such as `make`'s `?=`.

Since 7a77629490189757cf53972181c7aac1bd6a5257, the hook handles an unset `CLASSPATH` and already exports it when adding a JAR, making the top-level `export` redundant.

Thanks for nixpkgs!

### To reproduce:
```sh
rev=8de8d13f1f58965e27b3094d93486c849bb27430 # before
# rev=29f6d0c85500e9700958a4ae4702a89429125de6 # after

expr="let pkgs = import (builtins.getFlake \"github:aisamu/nixpkgs/$rev\") {};
      in pkgs.mkShell { packages = [ pkgs.setJavaClassPath ]; }"

env -u CLASSPATH nix print-dev-env --impure --expr "$expr" |
  grep -E '^(export )?CLASSPATH(=|$)'

env -u CLASSPATH nix develop --impure --expr "$expr" \
  -c bash -c 'printf "CLASSPATH=<%s>\n" "${CLASSPATH-UNSET}"'
```
#### Before:
```console
CLASSPATH=''
export CLASSPATH
CLASSPATH=<>
```
#### After, grep finds nothing and nix develop prints:
```console
CLASSPATH=<UNSET>
```
 I also checked that adding a package with a JAR under share/java still adds it to CLASSPATH.

### Things done

 - [x] Fits CONTRIBUTING.md (https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), pkgs/README.md (https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), maintainers/README.md
       (https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
 - [x] Follows the automation/AI policy (https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).
 - Built on platform:
   - [ ] x86_64-linux
   - [ ] aarch64-linux
   - [x] aarch64-darwin
 - Tested, as applicable:
   - [x] Basic functionality of all binary files, usually in ./result/bin/.
   - [ ] Ran nixpkgs-review on this PR. See nixpkgs-review usage (https://github.com/Mic92/nixpkgs-review#usage).
   - [x] Ran nixpkgs-review scoped to `-p setJavaClassPath` on aarch64-darwin (the unscoped version wanted to build _a lot_ of things)

NB: I'm targeting `staging` because two separate robots were adamant I'd be advised to do so anyway because this will touch/rebuild too many packages

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601930
base-commit: 4892b18aa41eec2dee2e6cdfffd3847326ed2368
