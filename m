From: "yaitskov" <yaitskov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Referrig haskell-stack-trace-plugin dependency breaks build
Date: Wed, 20 Apr 2022 05:40:49 +0000
Message-ID: <169397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169397
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have a Haskell project under hpack.
I wanted to plug in plugin `haskell-stack-trace-plugin` but nix-shell fails with:
```
Preprocessing library for haskell-stack-trace-plugin-0.1.1.1..
Building library for haskell-stack-trace-plugin-0.1.1.1..
[1 of 1] Compiling StackTrace.Plugin ( src/StackTrace/Plugin.hs, dist/build/StackTrace/Plugin.o )
[1 of 1] Compiling StackTrace.Plugin ( src/StackTrace/Plugin.hs, dist/build/StackTrace/Plugin.p_o )
Preprocessing executable 'example' for haskell-stack-trace-plugin-0.1.1.1..
Building executable 'example' for haskell-stack-trace-plugin-0.1.1.1..
[1 of 1] Compiling Main             ( example/Main.hs, dist/build/example/example-tmp/Main.o )
Linking dist/build/example/example ...
Preprocessing test suite 'test' for haskell-stack-trace-plugin-0.1.1.1..
Building test suite 'test' for haskell-stack-trace-plugin-0.1.1.1..
[1 of 2] Compiling StackTrace.PluginSpec ( test/StackTrace/PluginSpec.hs, dist/build/test/test-tmp/StackTrace/PluginSpec.o )
[2 of 2] Compiling Main             ( test/Spec.hs, dist/build/test/test-tmp/Main.o )
Linking dist/build/test/test ...
running tests
Running 1 test suites...
Test suite test: RUNNING...
/bin/sh: cabal: not found
test: Received ExitFailure 127 when running
Shell command: cabal install exe:example --installdir=./dist

Test suite test: FAIL
Test suite logged to: dist/test/haskell-stack-trace-plugin-0.1.1.1-test.log
0 of 1 test suites (0 of 1 test cases) passed.
builder for '/nix/store/q99p74lgwgh3yy938y0zk26pyaah5lyp-haskell-stack-trace-plugin-0.1.1.1.drv' failed with exit code 1
cannot build derivation '/nix/store/7mjbjalffacjrsm8137myp488v8i1x9l-ghc-8.6.5-with-packages.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7mjbjalffacjrsm8137myp488v8i1x9l-ghc-8.6.5-with-packages.drv' failed

```
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.11, Debian GNU/Linux, 10 (buster)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(gitlab-runner): `"nixpkgs-21.11pre308613.fd9984fd9a9, personal"`
 - channels(dan): `"nixpkgs-21.11pre326226.47b36ad103a, personal"`
 - nixpkgs: `/home/dan/.nix-defexpr/channels/nixpkgs`
```
nixpkgs version:
```
{
    "nixpkgs": {
        "branch": "master",
        "description": "Nix Packages collection",
        "homepage": "",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "795ef4f46f66c9ca6ab43929135f7ebb6170711b",
        "sha256": "1p9h0maxb5bcb566i71fg8gglsx3gqi762hpcf060jzyzgsrzh6z",
        "type": "tarball",
        "url": "https://github.com/NixOS/nixpkgs/archive/795ef4f46f66c9ca6ab43929135f7ebb6170711b.tar.gz",
        "url_template": "https://github.com/<owner>/<repo>/archive/<rev>.tar.gz"
    },

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169397
