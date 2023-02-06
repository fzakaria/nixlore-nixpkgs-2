From: "hxtmdev" <hxtmdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: graalvm 22.2.0+ breaks lib-only buildGraalvmNativeImage dependencies
Date: Mon, 06 Feb 2023 12:26:22 +0000
Message-ID: <214922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214922
X-GitHub-Login: hxtmdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Ever since dae7b421f7fd122dc5ce807be40ae9bd20ee78c1 (bisected) the optimized lib-only dependency mechanism from `buildGraalvmNativeImage` (see https://github.com/NixOS/nixpkgs/pull/147136) is not working anymore, resulting in huge closure sizes for `babashka` which make it unsuitable for inclusion in `streamLayeredImage`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use `nixpkgs-unstable`
2. `nix-build '<nixpkgs>' -A babashka && nix path-info -S ./result -h`
3. Observe `/nix/store/4y5lr208saw6lk4yn2f4g5pkfg22b0h8-babashka-1.1.172       1.1G`

### Expected behavior
The mechanism from https://github.com/NixOS/nixpkgs/pull/147136 should continue to work.
```
$ cd nixpkgs
$ git checkout dae7b421f7fd122dc5ce807be40ae9bd20ee78c1~
$ nix-build . -A babashka && nix path-info -S ./result -h
/nix/store/8509cqvgkp1dh1vi3wy6fxvza0yj30kr-babashka-0.8.157     110.5M
```
### Additional context
`ldd` outputs
```
libpthread.so.0 => /nix/store/l7vp7c9z03dspbmss3gq5wdwx5c6ifcq-graalvm11-ce-22.3.0/lib/svm/clibraries/linux-amd64/libpthread.so.0 (0x000074a23d31e000)
```
instead of the previously working
```
libpthread.so.0 => /nix/store/5h3k50dcplzc4hpalhl61ih581la43dn-graalvm11-ce-22.1.0-lib/lib/libpthread.so.0 (0x0000794b70126000)
```
Attempts to insert `svm/clibraries/linux-amd64/` around https://github.com/NixOS/nixpkgs/blob/b5cff429fa31ac5a2e1d22fc1d3c164bf09a3330/pkgs/development/compilers/graalvm/community-edition/mkGraal.nix#L200 and https://github.com/NixOS/nixpkgs/blob/b5cff429fa31ac5a2e1d22fc1d3c164bf09a3330/pkgs/build-support/build-graalvm-native-image/default.nix#L13 were unsuccessful so far. Someone more familiar with those things should have a look at it.

### Notify maintainers
@thiagokokada

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.81-1.fc32.qubes.x86_64, Debian GNU/Linux, 11 (bullseye), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(user): `"nixpkgs"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214922
