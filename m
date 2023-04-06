From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: howard-hinnant-date: error: cycle detected in the references of output 'dev' from output 'out'
Date: Thu, 06 Apr 2023 06:54:10 +0000
Message-ID: <224956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224956
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

howard-hinnant-date should be (cross-)compilable for Windows. I attempt to do so on the `nixos-22.11` channel, but the build fails with a `cycle detected [...] in the references of output 'dev' from output 'out'` error.

(The problem in principle is also present in the master branch, but it currently still contains tzdata-2022g, which due to a bug fails to cross compile for Windows. A backport for tzdata-2023a, which includes the fix for Windows, is already in staging-next but not yet in master. tzdata-2023a is already available in nixos-22.11, hence I refer to it for the purpose of this issue.)

The problem is that CMake files are installed into `$out/CMake` and reference paths, e.g. for include files, in the `dev` output. Combined with the (valid) reference from `dev` to `out`, this forms a cycle. Normally, Nixpkgs [moves](https://github.com/NixOS/nixpkgs/blob/5233fd2ba76a3accb5aaa999c00509a11fd0793c/pkgs/build-support/setup-hooks/multiple-outputs.sh#L157) cmake files to `dev`, but it only works for `$out/lib/cmake` paths, not for `$out/CMake`.

It is unclear to me, why howard-hinnant-date tries to install CMake files into `$out/CMake` in the first place; maybe an upstream issue. Other CMake-based packages, e.g. `re2`, install them into `$out/lib/cmake` from where they are correctly moved to the `dev` output.

### Steps To Reproduce

(`meta.platforms` is too restrictive, so I add windows manually)
```console
$ nix-build --no-out-link -E 'with (import <nixpkgs> {}); pkgsCross.mingwW64.howard-hinnant-date.overrideAttrs(oldAttrs: { meta = oldAttrs.meta // { platforms = oldAttrs.meta.platforms ++ lib.platforms.windows; }; })'
...
-- Installing: /nix/store/i56hlwc1ld8y3cxjhjydfp1zmqzizzx4-howard-hinnant-date-x86_64-w64-mingw32-3.0.1-dev/include/date/date.h
-- Installing: /nix/store/c6cclbhnzg2hmdvslm0n7fqam7wvphg5-howard-hinnant-date-x86_64-w64-mingw32-3.0.1/lib/libdate-tz.dll.a
-- Installing: /nix/store/c6cclbhnzg2hmdvslm0n7fqam7wvphg5-howard-hinnant-date-x86_64-w64-mingw32-3.0.1/bin/libdate-tz.dll
-- Installing: /nix/store/i56hlwc1ld8y3cxjhjydfp1zmqzizzx4-howard-hinnant-date-x86_64-w64-mingw32-3.0.1-dev/include/date/tz.h
-- Installing: /nix/store/c6cclbhnzg2hmdvslm0n7fqam7wvphg5-howard-hinnant-date-x86_64-w64-mingw32-3.0.1/CMake/dateTargets.cmake
-- Installing: /nix/store/c6cclbhnzg2hmdvslm0n7fqam7wvphg5-howard-hinnant-date-x86_64-w64-mingw32-3.0.1/CMake/dateTargets-release.cmake
-- Installing: /nix/store/c6cclbhnzg2hmdvslm0n7fqam7wvphg5-howard-hinnant-date-x86_64-w64-mingw32-3.0.1/CMake/dateConfig.cmake
-- Installing: /nix/store/c6cclbhnzg2hmdvslm0n7fqam7wvphg5-howard-hinnant-date-x86_64-w64-mingw32-3.0.1/CMake/dateConfigVersion.cmake
-- Installing: /nix/store/c6cclbhnzg2hmdvslm0n7fqam7wvphg5-howard-hinnant-date-x86_64-w64-mingw32-3.0.1/lib/pkgconfig/date.pc
...
error: cycle detected in build of '/nix/store/j461aylw2igqcvjf3sjbdg6xqsfsnqax-howard-hinnant-date-x86_64-w64-mingw32-3.0.1.drv' in the references of output 'dev' from output 'out'
```
This producing a non-split-package works and shows the problem:
```console
$ nix-build --no-out-link -E 'with (import <nixpkgs> {}); pkgsCross.mingwW64.howard-hinnant-date.overrideAttrs(oldAttrs: { outputs = ["out"]; meta = oldAttrs.meta // { platforms = oldAttrs.meta.platforms ++ lib.platforms.windows; }; })'
...
/nix/store/avpz26s9wcqz9hqxqc2g8v8j2kq1pmwa-howard-hinnant-date-x86_64-w64-mingw32-3.0.1
$ ls -l /nix/store/avpz26s9wcqz9hqxqc2g8v8j2kq1pmwa-howard-hinnant-date-x86_64-w64-mingw32-3.0.1
total 16
dr-xr-xr-x 2 root root 4096 Jan  1  1970 bin
dr-xr-xr-x 2 root root 4096 Jan  1  1970 CMake
dr-xr-xr-x 3 root root 4096 Jan  1  1970 include
dr-xr-xr-x 3 root root 4096 Jan  1  1970 lib
```
### Expected behavior

The package should be cross-compilable for Windows.

A relatively easy workaround would be to conditionally `mv $out/CMake $dev/lib/cmake` during `postInstall` if  `stdenv.hostPlatform.isWindows`. But it would also be interesting to better understand the problem and maybe fix it upstream. Or maybe `multiple-outputs.sh` should by default also move `$out/CMake` to the `$dev/lib/cmake`? The CMake search rules are described [here](https://cmake.org/cmake/help/latest/command/find_package.html#config-mode-search-procedure).

### Notify maintainers

@r-burns

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.20, NixOS, 22.11 (Raccoon), 22.11.git.0503d8f4b2c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-hardware, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224956
