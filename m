From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lua.lib: use toLua in generateLuarocksConfig
Date: Sun, 23 Apr 2023 00:59:16 +0000
Message-ID: <227714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227714
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This is follow-up for suggestion in #225496 from @teto about re-factoring `generateLuarocksConfig` to start using newly introduced `toLua` generator.

Commit for this PR is 3e60fd2ef657ea12d03fc8d587a8d9d2e0f9c48c . Other one is for previous PR.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
For `luaPackages.cqueues` generated `luarocks-config.lua` now looks like:
```
local_cache = ""
-- To prevent collisions when creating environments, we install the rock
-- files into per-package subdirectories
rocks_subdir = "cqueues-20200726-0-rocks"
-- first tree is the default target where new rocks are installed,
-- any other trees in the list are treated as additional sources of installed rocks for matching dependencies.
rocks_trees = {
  {
    ["name"] = "current",
    ["rocks_dir"] = "current",
    ["root"] = "/nix/store/2nzpqnv48b931ylxbd8y9hba5dqr6jrm-lua20200726.52-cqueues-20200726-0"
  }
}
-- For single-output external dependencies
external_deps_dirs = {
  "/nix/store/yrb14jdd2wh1xrzz4vlbsdn21vkvimsd-wrap-lua-hook",
  "/nix/store/kp355cm1wyv8dbx6rq79n823iarrq061-luarocks-3.9.1",
  "/nix/store/pi7ca6hpy4g82l96f9d8yk2k69q9wr0l-lua-5.2.4",
  "/nix/store/ggsmy3rwsr6q6ri45ck3jdqnz9cf6dm6-openssl-3.0.8-dev"
}
-- Some needed machinery to handle multiple-output external dependencies,
-- as per https://github.com/luarocks/luarocks/issues/766
variables = {
  ["CRYPTO_BINDIR"] = "/nix/store/05qna7girdhnzx38jkhr4yyh7gmnizv3-openssl-3.0.8-bin/bin",
  ["CRYPTO_INCDIR"] = "/nix/store/ggsmy3rwsr6q6ri45ck3jdqnz9cf6dm6-openssl-3.0.8-dev/include",
  ["CRYPTO_LIBDIR"] = "/nix/store/s8vg2h8xzqmjd72f3g3p1jqy2lbbapc6-openssl-3.0.8/lib",
  ["OPENSSL_BINDIR"] = "/nix/store/05qna7girdhnzx38jkhr4yyh7gmnizv3-openssl-3.0.8-bin/bin",
  ["OPENSSL_INCDIR"] = "/nix/store/ggsmy3rwsr6q6ri45ck3jdqnz9cf6dm6-openssl-3.0.8-dev/include",
  ["OPENSSL_LIBDIR"] = "/nix/store/s8vg2h8xzqmjd72f3g3p1jqy2lbbapc6-openssl-3.0.8/lib"
}



```
After `nix build .\#luaPackages.cqueues` can see in output of `ldd result/**/*.so`:
```
	linux-vdso.so.1 (0x00007fff591f4000)
	libssl.so.3 => /nix/store/s8vg2h8xzqmjd72f3g3p1jqy2lbbapc6-openssl-3.0.8/lib/libssl.so.3 (0x00007f1b3dbc8000)
	libcrypto.so.3 => /nix/store/s8vg2h8xzqmjd72f3g3p1jqy2lbbapc6-openssl-3.0.8/lib/libcrypto.so.3 (0x00007f1b3d74b000)
	libpthread.so.0 => /nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224/lib/libpthread.so.0 (0x00007f1b3d746000)
	libdl.so.2 => /nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224/lib/libdl.so.2 (0x00007f1b3d741000)
	librt.so.1 => /nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224/lib/librt.so.1 (0x00007f1b3d73c000)
	libm.so.6 => /nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224/lib/libm.so.6 (0x00007f1b3d65a000)
	libc.so.6 => /nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224/lib/libc.so.6 (0x00007f1b3d451000)
	/nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib64/ld-linux-x86-64.so.2 (0x00007f1b3dccb000)
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/227714
base-commit: 0c8d82a7a557bd47ab763ff6c32f0d94a33edd3c
