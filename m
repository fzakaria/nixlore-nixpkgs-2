From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: writeShellApplication should also accept path
Date: Fri, 07 Oct 2022 07:52:37 +0000
Message-ID: <194881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194881
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

To quickly package a bash script without the need to write a full derivation+wrappers, one can use `writeShellApplication` with the great `runtimeInputs` option to provide runtime dependencies. This works great except if the input to `text` is a path:
```
{ lib, stdenv, cowsay, writeShellApplication }:
writeShellApplication {
  name = "mycowsay";
  runtimeInputs = [ cowsay ];
  text = ./myshellscript.sh;
}

```
`myshellscript.sh`:
```
#!/bin/bash
cowsay "My first wrapper!"
```
In that case the shell script is called, but the interpreter is not patched, leading to an error at runtime.

A first solution is to use `text = builtins.readFile ./myshellscript.sh;` instead of `text = ./myshellscript.sh` (this works because the shebang is interpreted as a normal comment), but it could maybe be handy to also accept path and patch them automatically/making them executable (using the same procedure as the one in `mkDerivation`). This way we could even quickly package others scripts (python…) this way.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194881
