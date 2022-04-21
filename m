From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to build GraalVM on Darwin (x64_64)
Date: Thu, 21 Apr 2022 07:06:47 +0000
Message-ID: <169542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169542
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On current nixpkgs unstable, GraalVM 11 won't build (also breaking clojure-lsp, clj-kondo, babashka, etc).

### Steps To Reproduce
Steps to reproduce the behavior:
1. On macOS: `nix-build -A graalvm-ce https://github.com/nixos/nixpkgs/tarball/df78cc4e2a46fca75d14508a5d2ed3494add28ff`

### Expected behavior
It should build successfully

### Screenshots
```
this derivation will be built:
  /nix/store/ba7p6h4gir4v3cpjjbnqpr4dv06i9mmj-graalvm11-ce-22.0.0.2.drv
building '/nix/store/ba7p6h4gir4v3cpjjbnqpr4dv06i9mmj-graalvm11-ce-22.0.0.2.drv'...
...
/nix/store/7s0cvmgb2q71fw8ifg3pk8ps615zf0m9-graalvm11-ce-22.0.0.2/lib/libosxapp.dylib: fixing dylib
find: '/nix/store/qxa5swww0xc9l5b850fymd4dcm51b7z8-graalvm11-ce-22.0.0.2-lib': No such file or directory
find: '/nix/store/qxa5swww0xc9l5b850fymd4dcm51b7z8-graalvm11-ce-22.0.0.2-lib': No such file or directory
find: '/nix/store/qxa5swww0xc9l5b850fymd4dcm51b7z8-graalvm11-ce-22.0.0.2-lib': No such file or directory
find: '/nix/store/qxa5swww0xc9l5b850fymd4dcm51b7z8-graalvm11-ce-22.0.0.2-lib': No such file or directory
find: '/nix/store/qxa5swww0xc9l5b850fymd4dcm51b7z8-graalvm11-ce-22.0.0.2-lib': No such file or directory
find: '/nix/store/qxa5swww0xc9l5b850fymd4dcm51b7z8-graalvm11-ce-22.0.0.2-lib': No such file or directory
find: '/nix/store/qxa5swww0xc9l5b850fymd4dcm51b7z8-graalvm11-ce-22.0.0.2-lib': No such file or directory
find: '/nix/store/qxa5swww0xc9l5b850fymd4dcm51b7z8-graalvm11-ce-22.0.0.2-lib': No such file or directory
find: '/nix/store/qxa5swww0xc9l5b850fymd4dcm51b7z8-graalvm11-ce-22.0.0.2-lib': No such file or directory
find: '/nix/store/qxa5swww0xc9l5b850fymd4dcm51b7z8-graalvm11-ce-22.0.0.2-lib': No such file or directory
find: '/nix/store/qxa5swww0xc9l5b850fymd4dcm51b7z8-graalvm11-ce-22.0.0.2-lib': No such file or directory
find: '/nix/store/qxa5swww0xc9l5b850fymd4dcm51b7z8-graalvm11-ce-22.0.0.2-lib': No such file or directory
find: '/nix/store/qxa5swww0xc9l5b850fymd4dcm51b7z8-graalvm11-ce-22.0.0.2-lib': No such file or directory
find: '/nix/store/qxa5swww0xc9l5b850fymd4dcm51b7z8-graalvm11-ce-22.0.0.2-lib': No such file or directory
find: '/nix/store/qxa5swww0xc9l5b850fymd4dcm51b7z8-graalvm11-ce-22.0.0.2-lib': No such file or directory
find: '/nix/store/qxa5swww0xc9l5b850fymd4dcm51b7z8-graalvm11-ce-22.0.0.2-lib': No such file or directory
find: '/nix/store/qxa5swww0xc9l5b850fymd4dcm51b7z8-graalvm11-ce-22.0.0.2-lib': No such file or directory
find: '/nix/store/qxa5swww0xc9l5b850fymd4dcm51b7z8-graalvm11-ce-22.0.0.2-lib': No such file or directory
find: '/nix/store/qxa5swww0xc9l5b850fymd4dcm51b7z8-graalvm11-ce-22.0.0.2-lib': No such file or directory
find: '/nix/store/qxa5swww0xc9l5b850fymd4dcm51b7z8-graalvm11-ce-22.0.0.2-lib': No such file or directory
find: '/nix/store/qxa5swww0xc9l5b850fymd4dcm51b7z8-graalvm11-ce-22.0.0.2-lib': No such file or directory
find: '/nix/store/qxa5swww0xc9l5b850fymd4dcm51b7z8-graalvm11-ce-22.0.0.2-lib': No such file or directory
find: '/nix/store/qxa5swww0xc9l5b850fymd4dcm51b7z8-graalvm11-ce-22.0.0.2-lib': No such file or directory
running install tests
Hello World
error: builder for '/nix/store/ba7p6h4gir4v3cpjjbnqpr4dv06i9mmj-graalvm11-ce-22.0.0.2.drv' failed to produce output path for output 'lib' at '/nix/store/qxa5swww0xc9l5b850fymd4dcm51b7z8-graalvm11-ce-22.0.0.2-lib'
```

### Additional context
graalvm17-ce fails for the same reason.

### Notify maintainers
GraalVM package maintainers:
@bandresen
@volth
@hlolli
@glittershark
@babariviere
@ericdallo
@thiagokokada

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.7.0`
 - channels(djm): `"home-manager, nixpkgs"`
 - nixpkgs: `/Users/djm/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169542
