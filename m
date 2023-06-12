From: "Kamal Al Marhubi" <kamal@wave.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.polars: Fix build on darwin
Date: Mon, 12 Jun 2023 19:45:46 +0000
Message-ID: <237418.patch.f5ff9a0409d8@nixpkgs.nixlore.dev>
In-Reply-To: <237418@nixpkgs.nixlore.dev>
References: <237418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237418/commits/f5ff9a0409d8e457327b4c6720ab8f6644e1b3fe
X-GitHub-Login: kamalmarhubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build had been failing with an error like

       Compiling py-polars v0.17.11 (/private/tmp/nix-build-python3.10-polars-0.17.11.drv-0/source/py-polars)
    error: linking with `/nix/store/0a46pjq0isnpbzf4wi6v1pdcvaj6i43m-clang-wrapper-11.1.0/bin/cc` failed: exit status: 1
      |
      = note: LC_ALL="C" PATH="/nix/store/9zglgb7pvcvv7lxwdxzvjqs1w4kfyfgv-rustc-1.69.0/lib/rustlib/aarch64-apple-darwin/bin:/nix/store/x1nk3q6shnsfqphmq2l27gf585wnpf1x-python3-3.10.11/bin:/nix/store/g9kv74wk0xyikshim0drwbgf67zcc3qh-python3.10-p>
      = note: ld: framework not found Security
              clang-11: error: linker command failed with exit code 1 (use -v to see invocation)

Adding the Security framework to buildInputs appears to have solved
that.

Demonstration:

    $ read -r -d '' PYSRC <<EOF
    import platform
    print(platform.platform())

    import polars as pl

    s = pl.Series("a", [1, 2, 3, 4, 5])
    print(s)
    EOF
    $ nix shell --impure --expr \
    "with builtins.getFlake \"$PWD\"; with legacyPackages.aarch64-darwin; python3.withPackages (ps: with ps; [ polars ])" \
    --command python -c "$PYSRC"
    macOS-13.4-arm64-arm-64bit
    shape: (5,)
    Series: 'a' [i64]
    [
            1
            2
            3
            4
            5
    ]
---
 pkgs/development/python-modules/polars/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
index 2a1a9d85ff08..264b7a28b4da 100644
--- a/pkgs/development/python-modules/polars/default.nix
+++ b/pkgs/development/python-modules/polars/default.nix
@@ -6,6 +6,7 @@
 , libiconv
 , fetchFromGitHub
 , typing-extensions
+, darwin
 }:
 let
   pname = "polars";
@@ -48,7 +49,10 @@ buildPythonPackage {
 
   nativeBuildInputs = with rustPlatform; [ cargoSetupHook maturinBuildHook ];
 
-  buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
+  buildInputs = lib.optionals stdenv.isDarwin [
+    libiconv
+    darwin.apple_sdk.frameworks.Security
+  ];
 
   pythonImportsCheck = [ "polars" ];
   # nativeCheckInputs = [
@@ -62,7 +66,7 @@ buildPythonPackage {
   # ];
 
   meta = with lib; {
-    broken = (stdenv.isLinux && stdenv.isAarch64) || stdenv.isDarwin;
+    broken = (stdenv.isLinux && stdenv.isAarch64);
     description = "Fast multi-threaded DataFrame library in Rust | Python | Node.js ";
     homepage = "https://github.com/pola-rs/polars";
     license = licenses.asl20;
