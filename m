From: "vdot0x23" <vdot0x23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghdl-llvm is missing zlib at runtime
Date: Wed, 17 Feb 2021 14:19:45 +0000
Message-ID: <113401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113401
X-GitHub-Login: vdot0x23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


**To Reproduce**
Steps to reproduce the behavior:
1. Install `ghdl-llvm` and compile e.g. hello.vhdl (`ghdl -a hello.vhdl`, `ghdl -e hello_world`)
```
$ ghdl -e hello_world
/nix/store/rqfgki7ck1bxqhk3hd7wziqhahjadfbj-binutils-2.35.1/bin/ld: cannot find -lz
collect2: error: ld returned 1 exit status
ghdl:error: compilation error 
```
**Expected behavior**
Succesfull compilation.

**Additional context**
Can be worked around by installing `zlib` as per https://github.com/ghdl/ghdl/issues/122

**Notify maintainers**

@lucus16

**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.97, NixOS, 21.05pre270342.64b46178838 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(vdot0x23): `"pkg-21.03pre253060.a322b32e9d7"`
 - channels(root): `"nixos-21.05pre270342.64b46178838"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: ghdl-llvm
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113401
