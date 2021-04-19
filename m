From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Processes started by cross emulator can't exec other binaries (?)
Date: Mon, 19 Apr 2021 17:13:08 +0000
Message-ID: <119885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119885
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Consider the following expression where `koka` is a shell script created using `wrapProgram`:
```nix
{ pkgs ? import <nixpkgs> {} }:

with pkgs;

let
  kokaHelloWorld = writeText "hello.kk" ''
    fun main() {
      println("Hello, World!");
    }
  '';

  crossTest = crossPkgs:
    crossPkgs.runCommand "koka-cross-test" {} ''
      ${crossPkgs.stdenv.hostPlatform.emulator crossPkgs.buildPackages} \
        ${crossPkgs.koka}/bin/koka ${kokaHelloWorld} \
        > $out
    '';
in

crossTest pkgsCross.aarch64-multiplatform
```
This will fail with the following error message:
```
Error while loading /nix/store/dnv68agszwxm9rw4njsjl2di3fvvvzph-koka-2.1.1-aarch64-unknown-linux-gnu/bin/koka: Exec format error
```
At first I suspected that qemu can't deal with shebang scripts for some reason since swapping out `koka` for `.koka-wrapped`
works (at least the binary runs, but fails due to missing certain environment variables). But the issue seems to be even worse than that:

* Using `${crossPkgs.bash} -c ${crossPkgs.koka}/bin/koka` doesn't work
* Using `${crossPkgs.bash} -c ${crossPkgs.koka}/bin/.koka-wrapped` doesn't work

Seems like it's pretty much impossible for a process started by the emulator to call `exec` without running into executable format issues. Not sure if this is fixable without launching a full VM?!

Note that this makes most sense to test against #119468.

**Notify maintainers**

cc @Ericson2314 @matthewbauer @siraben

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119885
