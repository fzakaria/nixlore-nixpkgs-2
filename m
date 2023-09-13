From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ucg: cleanup
Date: Wed, 13 Sep 2023 02:49:27 +0000
Message-ID: <254867.patch.e010acb253e3@nixpkgs.nixlore.dev>
In-Reply-To: <254867@nixpkgs.nixlore.dev>
References: <254867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254867/commits/e010acb253e38c57ddc4cd36d1274075a13e05d0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use rec-less, overlay-style overridable recursive attributes (in effect since
https://github.com/NixOS/nixpkgs/pull/119942);
- Remove installCheckPhase
  - Change it to a separated derivation inside passthru.tests
- Set meta.mainProgram
---
 pkgs/by-name/uc/ucg/package.nix      | 54 ++++++++++++++++++++++++
 pkgs/by-name/uc/ucg/tests/simple.nix | 26 ++++++++++++
 pkgs/tools/text/ucg/default.nix      | 61 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 -
 4 files changed, 80 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/by-name/uc/ucg/package.nix
 create mode 100644 pkgs/by-name/uc/ucg/tests/simple.nix
 delete mode 100644 pkgs/tools/text/ucg/default.nix

diff --git a/pkgs/by-name/uc/ucg/package.nix b/pkgs/by-name/uc/ucg/package.nix
new file mode 100644
index 000000000000..99d1b90c43df
--- /dev/null
+++ b/pkgs/by-name/uc/ucg/package.nix
@@ -0,0 +1,54 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, callPackage
+, pkg-config
+, pcre
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ucg";
+  version = "unstable-2022-09-03";
+
+  src = fetchFromGitHub {
+    owner = "gvansickle";
+    repo = "ucg";
+    rev = "cbb185e8adad6546b7e1c5e9ca59a81f98dca49f";
+    hash = "sha256-Osdyxp8DoEjcr2wQLCPqOQ2zQf/0JWYxaDpZB02ACWo=";
+  };
+
+  outputs = [ "out" "man" ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    pcre
+  ];
+
+  passthru.tests = {
+    simple = callPackage ./tests/simple.nix {
+      ucg = finalAttrs.finalPackage;
+    };
+  };
+
+  meta =  {
+    homepage = "https://gvansickle.github.io/ucg/";
+    description = "Grep-like tool for searching large bodies of source code";
+    longDescription = ''
+      UniversalCodeGrep (ucg) is an extremely fast grep-like tool specialized
+      for searching large bodies of source code. It is intended to be largely
+      command-line compatible with Ack, to some extent with ag, and where
+      appropriate with grep. Search patterns are specified as PCRE regexes.
+    '';
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "ucg";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.unix;
+    broken = stdenv.isAarch64 || stdenv.isDarwin;
+  };
+})
+# TODO: report upstream
diff --git a/pkgs/by-name/uc/ucg/tests/simple.nix b/pkgs/by-name/uc/ucg/tests/simple.nix
new file mode 100644
index 000000000000..09910d0829da
--- /dev/null
+++ b/pkgs/by-name/uc/ucg/tests/simple.nix
@@ -0,0 +1,26 @@
+{ lib
+, stdenv
+, ucg
+}:
+
+stdenv.mkDerivation {
+  pname = "ucg-test";
+  inherit (ucg) version;
+
+  nativeBuildInputs = [ ucg ];
+
+  dontInstall = true;
+
+  buildCommand = ''
+    testFile=$(mktemp /tmp/ucg-test.XXXX)
+    echo -ne 'Lorem ipsum dolor sit amet\n2.7182818284590' > $testFile
+    ucg 'dolor' $testFile || { rm $testFile; exit -1; }
+    ucg --ignore-case 'lorem' $testFile || { rm $testFile; exit -1; }
+    ucg --word-regexp '2718' $testFile && { rm $testFile; exit -1; }
+    ucg 'pisum' $testFile && { rm $testFile; exit -1; }
+    rm $testFile
+    touch $out
+  '';
+
+  meta.timeout = 10;
+}
diff --git a/pkgs/tools/text/ucg/default.nix b/pkgs/tools/text/ucg/default.nix
deleted file mode 100644
index e546a604252a..000000000000
--- a/pkgs/tools/text/ucg/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, pkg-config
-, pcre
-}:
-
-stdenv.mkDerivation {
-  pname = "ucg";
-  version = "unstable-2022-09-03";
-
-  src = fetchFromGitHub {
-    owner = "gvansickle";
-    repo = "ucg";
-    rev = "cbb185e8adad6546b7e1c5e9ca59a81f98dca49f";
-    hash = "sha256-Osdyxp8DoEjcr2wQLCPqOQ2zQf/0JWYxaDpZB02ACWo=";
-  };
-
-  outputs = [ "out" "man" ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    pcre
-  ];
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    testFile=$(mktemp /tmp/ucg-test.XXXX)
-    echo -ne 'Lorem ipsum dolor sit amet\n2.7182818284590' > $testFile
-    $out/bin/ucg 'dolor' $testFile || { rm $testFile; exit -1; }
-    $out/bin/ucg --ignore-case 'lorem' $testFile || { rm $testFile; exit -1; }
-    $out/bin/ucg --word-regexp '2718' $testFile && { rm $testFile; exit -1; }
-    $out/bin/ucg 'pisum' $testFile && { rm $testFile; exit -1; }
-    rm $testFile
-
-    runHook postInstallCheck
-  '';
-
-  meta =  {
-    homepage = "https://gvansickle.github.io/ucg/";
-    description = "Grep-like tool for searching large bodies of source code";
-    longDescription = ''
-      UniversalCodeGrep (ucg) is an extremely fast grep-like tool specialized
-      for searching large bodies of source code. It is intended to be largely
-      command-line compatible with Ack, to some extent with ag, and where
-      appropriate with grep. Search patterns are specified as PCRE regexes.
-    '';
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    platforms = lib.platforms.unix;
-    broken = stdenv.isAarch64 || stdenv.isDarwin;
-  };
-}
-# TODO: report upstream
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 56920d0d95bb..74bddbbc66a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8864,8 +8864,6 @@ with pkgs;
 
   robodoc = callPackage ../tools/text/robodoc { };
 
-  ucg = callPackage ../tools/text/ucg { };
-
   grive2 = callPackage ../tools/filesystems/grive2 { };
 
   groff = callPackage ../tools/text/groff { };
