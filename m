From: "wykurz" <wykurz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell does not override libs previously installed via nix-env
Date: Fri, 21 Oct 2022 22:23:00 +0000
Message-ID: <197129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197129
X-GitHub-Login: wykurz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In an environment that uses a package that provides some libraries like `binutils`:
```nix
      devtoolsEnv = super.lowPrio (super.buildEnv {
        name = "devtoolsEnv";
        paths = with self;
        [
          binutils-unwrapped
          ...
        ];
      });
```
Running a shell like this:
```nix
{
  pkgs ? import <nixpkgs> {
    crossSystem = { config = "armv7l-unknown-linux-gnueabihf"; };
  }
}:
pkgs.mkShell { }
```
Will produce a broken environment:
```bash
> echo $LD
armv7l-unknown-linux-gnueabihf-ld
> $LD
/nix/store/nx12g0hvhajddcz93zzh4m4lxf1pzsri-armv7l-unknown-linux-gnueabihf-binutils-2.38/bin/armv7l-unknown-linux-gnueabihf-ld: symbol lookup error: /nix/store/nx12g0hvhajddcz93zzh4m4lxf1pzsri-armv7l-unknown-linux-gnueabihf-binutils-2.38/bin/armv7l-unknown-linux-gnueabihf-ld: undefined symbol: elf32_arm_fix_exidx_coverage
```
The issue is that the linker depends on a number of shared objects that have NOT been overridden by the shell because they were already specified by the nix-env.

### Steps To Reproduce
1. Running on nixos-22.05.
2. Run `nix-env -iA nixos.binutils-unwrapped`
3. Run the shell:
```nix
{
  pkgs ? import <nixpkgs> {
    crossSystem = { config = "armv7l-unknown-linux-gnueabihf"; };
  }
}:
pkgs.mkShell { }
```4. Try running `$LD`

### Expected behavior
A nix-shell should produce a working environment, overriding any pre-existing nix-env dependencies.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197129
