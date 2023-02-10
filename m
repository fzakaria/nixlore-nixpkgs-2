From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docs: writeScript does not patch shebang lines
Date: Fri, 10 Feb 2023 10:36:17 +0000
Message-ID: <215671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215671
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i was surprised that [writeScript](https://github.com/NixOS/nixpkgs/blob/f99bf63ba8d48adf375414cf880e550fd9dde2c8/pkgs/build-support/trivial-builders.nix#L214) does not patch shebang lines
```nix
writeScript "hello.sh" "#!/bin/sh\necho hello\n"
```
actual result
```sh
#!/bin/sh
echo hello
```
expected result
```sh
#!/nix/store/y0g1mvsr6vygr61f9znljik9kl0x0inc-bash-5.1-p16/bin/sh
echo hello
```
at least this should be mentioned in the docs. something like

> Note: This will not patch shebang lines. See writeShellScript or writeScriptAndPatchShebang

### writeShellScript

adds a shebang line
```nix
writeShellScript "hello.sh" "#!/bin/sh\necho hello\n"
```
```sh
#!/nix/store/y0g1mvsr6vygr61f9znljik9kl0x0inc-bash-5.1-p16/bin/bash
#!/bin/sh
echo hello
```
### stdenvNoCC.mkDerivation

patches the shebang line = works as expected

but:
what is the cost of `stdenvNoCC.mkDerivation` compared to `runCommand`?
```nix
let
  writeScript = name: text:
    stdenvNoCC.mkDerivation rec {
      inherit name text;
      destination = "";
      executable = true;
      passAsFile = [ "text" ];
      checkPhase = "";
      buildCommand = ''
        # writeTextFile
        target=$out${lib.escapeShellArg destination}
        mkdir -p "$(dirname "$target")"
        if [ -e "$textPath" ]; then
          mv "$textPath" "$target"
        else
          echo -n "$text" > "$target"
        fi
        mkdir -p "$(dirname "$target")"
        eval "$checkPhase"
        (test -n "$executable" && chmod +x "$target") || true
        # patchShebangs
        if [ -n "$executable" ]; then
          patchShebangs "$target"
        fi
      '';
    };
in
writeScript "hello.sh" "#!/bin/sh\necho hello\n"
```
result
```sh
#!/nix/store/y0g1mvsr6vygr61f9znljik9kl0x0inc-bash-5.1-p16/bin/sh
echo hello
```
### writeTextFile + patchShebangs

not working
```nix
writeTextFile {
  name =  "hello.sh";
  text = "#!/bin/sh\necho hello\n";
  checkPhase = "patchShebangs $target";
}
```
result
```sh
#!/bin/sh
echo hello
```
### writeShellApplication

this is overkill, and it does not patch the shebang
```nix
writeShellApplication {
  name =  "hello.sh";
  text = "#!/bin/sh\necho hello\n";
}
```
```sh
#!/nix/store/y0g1mvsr6vygr61f9znljik9kl0x0inc-bash-5.1-p16/bin/bash
set -o errexit
set -o nounset
set -o pipefail

#!/bin/sh
echo hello
```
### Steps To Reproduce

repro
```
#!/usr/bin/env bash

tempdir=$(mktemp -d)
(set -x; cd $tempdir)

cat >default.nix <<'EOF'
{ pkgs ? import <nixpkgs> {} }:
with pkgs;
writeScript "hello.sh" "#!/bin/sh\necho hello\n"
EOF

nix-build .

head -v -n999 result

echo mode:
readlink -f result |
xargs stat -c"%a %n"

rm -rf $tempdir
```
```
+ cd /tmp/tmp.1drWjzIxZM
/nix/store/wnlkbab0pm9aa72fikxhcn3fmi3d5r6q-hello.sh
==> result <==
#!/bin/sh
echo hello
mode:
555 /nix/store/wnlkbab0pm9aa72fikxhcn3fmi3d5r6q-hello.sh
```
### Notify maintainers

git blame: 024eb9a5a52d9b7876c352ca2471f1829ec12777 @disassembler @roberth

### Metadata

nixpkgs version 2b34f950744ce16fa7e97dad362cda680f59fa4b

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215671
