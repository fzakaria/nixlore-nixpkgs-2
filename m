From: "wexder" <wexder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Netmaker
Date: Sat, 15 Jul 2023 13:00:55 +0000
Message-ID: <243641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243641
X-GitHub-Login: wexder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *netmaker-full*

### Build log

```
installing
building '/nix/store/92b1dawip64idhpzawgbi7cknmjnf4rf-netmaker-0.20.3.drv'...
unpacking sources
unpacking source archive /nix/store/wwrpi7kf38wn1nk2pg197f69h233zxd3-source
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
building
Building subPackage ./.
Building subPackage ./netclient
no Go files in /build/source/netclient
running tests
?       github.com/gravitl/netmaker     [no test files]
no Go files in /build/source/netclient
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g5w12f2pfsr3xczc82ci6rzfdnbq4yfn-netmaker-0.20.3
shrinking /nix/store/g5w12f2pfsr3xczc82ci6rzfdnbq4yfn-netmaker-0.20.3/bin/netmaker
checking for references to /build/ in /nix/store/g5w12f2pfsr3xczc82ci6rzfdnbq4yfn-netmaker-0.20.3...
patching script interpreter paths in /nix/store/g5w12f2pfsr3xczc82ci6rzfdnbq4yfn-netmaker-0.20.3
stripping (with command strip and flags -S -p) in  /nix/store/g5w12f2pfsr3xczc82ci6rzfdnbq4yfn-netmaker-0.20.3/bin
building '/nix/store/ajx408s7aprdjfh604acbqjjlh6v8ccd-user-environment.drv'...
```

### Additional context

The netmaker package installs. But netclient subpackages fails to install.
Note:
This happens also on totally clean Nixos installation, not just on Arch.

### Notify maintainers
@urandom2

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (1.10 MiB download, 6.93 MiB unpacked):
  /nix/store/148x9bca5p18var9kj79pc3d589djrk8-bash-interactive-5.2-p15
  /nix/store/k57fgpvjv1z5lk7w5p5lhp9ikvj04i0i-nix-info
copying path '/nix/store/148x9bca5p18var9kj79pc3d589djrk8-bash-interactive-5.2-p15' from 'https://cache.nixos.org'...
copying path '/nix/store/k57fgpvjv1z5lk7w5p5lhp9ikvj04i0i-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.2-zen1-1-zen, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - nixpkgs: `/home/wexder/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243641
