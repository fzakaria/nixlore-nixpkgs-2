From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Lean] incomplete derivation
Date: Tue, 03 Nov 2020 18:27:37 +0000
Message-ID: <102647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102647
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
For some reason neither of nix-env, nix-build or nix-shell compile Lean standard library, i.e. there are no .olean files. This results in abysmal performance even on trivial code, because every time it needs to recompile entire library in memory.

Also, there is no leanstatic.a installed.

**To Reproduce**
Steps to reproduce the behavior:
1. Run `nix-shell -p lean`
2. Run `find $(dirname $(readlink $(which lean)))/.. -name '*.olean' -type f`

**Expected behavior**
There should be compiled .olean files.

**Additional context**
Building Lean manually using `cmake; make` compiles standard_library by default without issues. Also, there was no such issue on older NixOS.

**Notify maintainers**
@gebner @thoughtpolice

**Metadata**
 - system: `"i686-linux"`
 - host os: `Linux 4.19.152, NixOS, 20.09.1469.13d0c311e3a (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102647
