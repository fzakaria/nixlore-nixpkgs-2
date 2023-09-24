From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cached-nix-shell
Date: Sun, 24 Sep 2023 21:20:48 +0000
Message-ID: <257137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257137
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build cached-nix-shell on arm darwin

### Build log

```
error: builder for '/nix/store/cmv7wpqk2n8013iih1wqm2sa6cs7vbvy-cached-nix-shell-0.1.5.drv' failed with exit code 2;
       last 10 log lines:
       >                         entries = reallocarray(entries, entries_total *= 2, sizeof(char*));
       >                                   ^
       > trace-nix.c:226:12: warning: incompatible integer to pointer conversion assigning to 'char **' from 'int' [-Wint-conversion]
       >                         entries = reallocarray(entries, entries_total *= 2, sizeof(char*));
       >                                 ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > 4 warnings and 1 error generated.
       > make[1]: *** [Makefile:12: build/trace-nix.so] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-cached-nix-shell-0.1.5.drv-0/source/nix-trace'
       > make: *** [nix/Makefile:6: post-build] Error 2
       > /nix/store/x3s84jwqal1gqhc5w7qx291fm5vqqjxh-stdenv-darwin/setup: line 153: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/cmv7wpqk2n8013iih1wqm2sa6cs7vbvy-cached-nix-shell-0.1.5.drv'.
error: 1 dependencies of derivation '/nix/store/nyvm5zz9hb6vz7px5sxs16zrbq7330xy-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9zbyzqai38p7wgs77dp6w8pk0rzldmw3-darwin-system-23.11.20230919.5ba549e+darwin4.afeddc4.drv' failed to build
```

### Additional context

Add any other context about the problem here.

### Notify maintainers

@xzfc 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.6.0, macOS 13.5.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.0`
 - channels(marcus): `"darwin"`
 - channels(root): `""`
 - nixpkgs: `/run/current-system/sw/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257137
