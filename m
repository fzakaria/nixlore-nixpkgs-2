From: "diefans" <diefans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NodeJS shell.nix from nixos.wiki example does not work
Date: Thu, 27 Jul 2023 12:00:29 +0000
Message-ID: <245726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245726
X-GitHub-Login: diefans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I cannot get the example from https://nixos.wiki/wiki/Node.js#Example_nix_shell_for_Node.js_development to work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. create the `shell.nix` as in the example
2. my `.envrc`:
```
export NIXPKGS_ALLOW_INSECURE=1
use nix
```
3. my `.nvmrc`
```
16.16.0
```
4. `direnv allow`

### Expected behavior
NodeJS 16.16.0 is available.

### Additional context
```
[...]
configure flags: --prefix=/nix/store/8dkcfq5df15imcm02d3i4x7kfzk76vp2-nodejs-slim-16.16.0 --shared-libuv --shared-libuv-libpath=/nix/store/c70parvipldqrfip3cmdq6xdxrpk2scd-libuv-1.46.0/lib --shared-openssl --shared-openssl-libpath=/nix/store/xal21vd4d9nfwjkcvw0fyq6ivsbxg1pz-openssl-3.0.9/lib --shared-zlib --shared-zlib-libpath=/nix/store/5p62fc7h9ij36fqsxlbq73mbwdhnmbkv-zlib-1.2.13/lib --with-intl=system-icu --without-dtrace --without-npm
Node.js configure: Found Python 2.7.18...
Please use python3.10 or python3.9 or python3.8 or python3.7 or python3.6.
error: builder for '/nix/store/x7yznifzn9h0kc48ig21sjlizxnhv8q8-nodejs-slim-16.16.0.drv' failed with exit code 1;
       last 10 log lines:
       > ./android-configure: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6dlr3skfhxpyphipg2bqnj52999banh-bash-5.2-p15/bin/bash"
       > updateAutotoolsGnuConfigScriptsPhase
       > Updating Autotools / GNU config script to a newer upstream version: ./deps/cares/config.sub
       > Updating Autotools / GNU config script to a newer upstream version: ./deps/cares/config.guess
       > configuring
       > fixing libtool script ./deps/cares/ltmain.sh
       > ./deps/cares/configure
       > configure flags: --prefix=/nix/store/8dkcfq5df15imcm02d3i4x7kfzk76vp2-nodejs-slim-16.16.0 --shared-libuv --shared-libuv-libpath=/nix/store/c70parvipldqrfip3cmdq6xdxrpk2scd-libuv-1.46.0/lib --shared-openssl --shared-openssl-libpath=/nix/store/xal21vd4d9nfwjkcvw0fyq6ivsbxg1pz-openssl-3.0.9/lib --shared-zlib --shared-zlib-libpath=/nix/store/5p62fc7h9ij36fqsxlbq73mbwdhnmbkv-zlib-1.2.13/lib --with-intl=system-icu --without-dtrace --without-npm
       > Node.js configure: Found Python 2.7.18...
       > Please use python3.10 or python3.9 or python3.8 or python3.7 or python3.6.
       For full logs, run 'nix log /nix/store/x7yznifzn9h0kc48ig21sjlizxnhv8q8-nodejs-slim-16.16.0.drv'.
```


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.14-zen1, NixOS, 22.05 (Quokka), 22.05.4694.380be19fbd2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nix-ld, nixos-22.05, nixos-21.11-21.11, unstable"`
 - channels(olli): `"nixgl, rust-overlay"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245726
