From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix develop --check` seems to leak in `$SHELL` with clangStdEnv
Date: Thu, 27 Apr 2023 20:22:32 +0000
Message-ID: <228587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228587
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

clangStdenv seems to leak the `SHELL` env var into checks, where stdenv doesn't. This causes problems if `$SHELL` is set to `fish` etc. 

Given a flake containing a package built with `clangStdenv.mkDerivation`:

```
> SHELL=fail nix develop --check
check flags: SHELL=fail VERBOSE=y test
echo foo
make: fail: No such file or directory
make: *** [GNUmakefile:3: test] Error 127
```
### Repro

1. `git clone https://gist.github.com/edrex/40be5da8e89759b026f60587665d325c`
2. `SHELL=fail nix develop --check`

### Expected behavior

Check runs with `bash`

### Context

- I wasn't successful finding where the LLVM specialization of `stdenv`'s `setup.sh` is made. Who to @?
- Possible this is a `nix` CLI bug that is masked by something `stdenv` does?


### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.21, NixOS, 23.05 (Stoat)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228587
