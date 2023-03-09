From: "0xdeb7ef" <0xdeb7ef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: musl
Date: Thu, 09 Mar 2023 02:48:03 +0000
Message-ID: <220258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220258
X-GitHub-Login: 0xdeb7ef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Override the `storeDir` and `stateDir` using an overlay, [example](https://yann.hodique.info/blog/nix-in-custom-location).
2. Install Nix twice:
2.a `nix-env -i nix nss-cacert` (building Nix that targets new store, but lives in old store)
2.b `nix-env -i nix nss-cacert` (building Nix that targets and lives in new store)
3. Wait for error.

### Build log
```
[...]
error: hash mismatch in fixed-output derivation '/[redacted]/nix/store/dxbjii0l26rymrg02wgnpa7f8zr9zqyg-sys-cdefs.h.drv':
         specified: sha256-MLttfg4LYfzZXYMMN2yCmmFLzkaDwbl+BsIB7Cxug5o=
            got:    sha256-FbHdhnEKTF/AZU29hxllsidHTrf1RTHuuv/+jBBh8Q4=
[...]
```
### Additional context

I'm trying to build Nix with a different store path, so it's trying to build musl, but it fails due to a hash mismatch.
Current hash `16l3dqnfq0f20rzbkhc38v74nqcsh9n3f343bpczqq8b1rz6vfrh` in https://github.com/NixOS/nixpkgs/blob/c90c4025bb6e0c4eaf438128a3b2640314b1c58d/pkgs/os-specific/linux/musl/default.nix#L6-L9 should actually be `03pic488rzpzpbp32igmnx74f9xjclcqggadcp05yk0af63dvc8m` since that file was recently [updated](https://git.alpinelinux.org/aports/commit/main/libc-dev/sys-cdefs.h?id=30f3fb2b217d711c7343a78b185b035a2418b3b5). However, I was told it would be better to include the commit ref in the URL instead of relying on the main branch.

### Notify maintainers

@thoughtpolice @dtzWill

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.11-76060111-generic, Pop!_OS, 22.04 LTS, nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(user): `"nixpkgs"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220258
