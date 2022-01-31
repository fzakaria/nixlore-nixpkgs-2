From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.afdko: fix build against fonttols-4.28
Date: Mon, 31 Jan 2022 09:22:04 +0000
Message-ID: <157493.patch.c85b875e78a4@nixpkgs.nixlore.dev>
In-Reply-To: <157493@nixpkgs.nixlore.dev>
References: <157493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157493/commits/c85b875e78a463ba1a7c5830b036e48dea5397e8
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change afdko fails to build in `staging` as:

    $ nix build -f . python3Packages.afdko
    ...
    python3.9-afdko> AttributeError: 'Options' object has no attribute 'allowVID'
---
 pkgs/development/python-modules/afdko/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
index abe6bad71d9a..14bb54f9f6ca 100644
--- a/pkgs/development/python-modules/afdko/default.nix
+++ b/pkgs/development/python-modules/afdko/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, buildPythonPackage, fetchPypi, pythonOlder
+{ lib, stdenv, buildPythonPackage, fetchPypi, fetchpatch, pythonOlder
 , fonttools, defcon, lxml, fs, unicodedata2, zopfli, brotlipy, fontpens
 , brotli, fontmath, mutatormath, booleanoperations
 , ufoprocessor, ufonormalizer, psautohint, tqdm
@@ -39,6 +39,14 @@ buildPythonPackage rec {
     ./no-pypi-build-tools.patch
     # Use antlr4 runtime from nixpkgs and link it dynamically
     ./use-dynamic-system-antlr4-runtime.patch
+
+    # Pull upstream fix for fonttools compatibility:
+    #  https://github.com/adobe-type-tools/afdko/pull/1423
+    (fetchpatch {
+      name = "fonttools-4.28.patch";
+      url = "https://github.com/adobe-type-tools/afdko/commit/120752c50a562e4f6c12ff4be1e3bd96ed664e82.patch";
+      sha256 = "1hz30kd7dwdrkmfgma3fs2ps7l3mpgi7hkm6rsz642ifs2j8hca4";
+    })
   ];
 
   # setup.py will always (re-)execute cmake in buildPhase
