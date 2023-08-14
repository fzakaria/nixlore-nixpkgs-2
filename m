From: "skyrgobbler" <skyrgobbler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ostree-aarch64-unknown-linux-gnu-2023.2
Date: Mon, 14 Aug 2023 19:21:53 +0000
Message-ID: <249177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249177
X-GitHub-Login: skyrgobbler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build nixpkgs#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.ostree`

### Build log

```
       last 10 log lines:
       >     self.compiler.preprocess(source=source,
       >   File "/nix/store/2c7sgx69p6mmp76cvmi5j6c72dj76jj8-python3-3.10.12/lib/python3.10/distutils/unixccompiler.py", line 109, in preprocess
       >     raise CompileError(msg)
       > distutils.errors.CompileError: command 'gcc' failed: No such file or directory
       > make[2]: *** [/nix/store/8xjsffchr95bdirp0xaflc5nqv9d5qaf-gobject-introspection-aarch64-unknown-linux-gnu-1.76.1-dev/share/gobject-introspection-1.0/Makefile.introspection:156: OSTree-1.0.gir] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[2]: Leaving directory '/build/libostree-2023.2'
       > make[1]: *** [Makefile:7822: all-recursive] Error 1
       > make[1]: Leaving directory '/build/libostree-2023.2'
       > make: *** [Makefile:3181: all] Error 2
```
Full log at
[log.log](https://github.com/NixOS/nixpkgs/files/12338861/log.log)


### Additional context

Whilst trying to compile a patched linux kernel for the ClockworkPi DevTerm A06 I was getting issues when cross compiling from x86_64-linux when getting to the ostree build. Interestingly if I do an emulated compilation (`nix build nixpkgs#legacyPackages.aarch64-linux.ostree`) the compilation succeeds, but I can't use this output in the full cross compilation of the linux kernel.

### Notify maintainers

@copumpkin @figsoda 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.7, NixOS, 23.11 (Tapir), 23.11.20230802.4a56ce9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249177
