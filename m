From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_csslint:_0.10.0_=E2=86=92_1.0.5,_fix_broken_executa?= =?utf-8?q?ble?=
Date: Tue, 23 May 2023 16:48:03 +0000
Message-ID: <233649.patch.02c8450a59f0@nixpkgs.nixlore.dev>
In-Reply-To: <233649@nixpkgs.nixlore.dev>
References: <233649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233649/commits/02c8450a59f007a4ff41c9c79c00fcdde2c1e172
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Close #233644 by removing the duplicate (& out-of-date) derivation.
---
 pkgs/development/web/csslint/default.nix | 35 ------------------------
 pkgs/top-level/all-packages.nix          |  2 +-
 2 files changed, 1 insertion(+), 36 deletions(-)
 delete mode 100644 pkgs/development/web/csslint/default.nix

diff --git a/pkgs/development/web/csslint/default.nix b/pkgs/development/web/csslint/default.nix
deleted file mode 100644
index 9a8169429791..000000000000
--- a/pkgs/development/web/csslint/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib, stdenv, fetchurl, nodejs }:
-
-stdenv.mkDerivation rec {
-  version = "0.10.0";
-  pname = "csslint";
-
-  src = fetchurl {
-    url = "https://registry.npmjs.org/csslint/-/${pname}-${version}.tgz";
-    sha256 = "1gq2x0pf2p4jhccvn3y3kjhm1lmb4jsfdbzjdh924w8m3sr9jdid";
-  };
-
-  # node is the interpreter used to run this script
-  buildInputs = [ nodejs ];
-
-  installPhase = ''
-    sed -i "s/path\.join/path\.resolve/g" cli.js # fixes csslint issue #167
-    mkdir -p $out/bin;
-    cp -r * $out/bin
-    mv $out/bin/cli.js $out/bin/csslint
-  '';
-
-  meta = with lib; {
-    description = "Checks CSS for syntax errors and other problems";
-    longDescription = ''
-      CSSLint is a tool to help point out problems with your CSS
-      code. It does basic syntax checking as well as applying a set of
-      rules to the code that look for problematic patterns or signs of
-      inefficiency. The rules are all pluggable, so you can easily
-      write your own or omit ones you don't want. '';
-    homepage = "https://nodejs.org";
-    license = licenses.bsd2;
-    maintainers = [ maintainers.goibhniu ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20ff64f9b3b5..071e45eee1c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18135,7 +18135,7 @@ with pkgs;
 
   csmith = callPackage ../development/tools/misc/csmith { };
 
-  csslint = callPackage ../development/web/csslint { };
+  inherit (nodePackages) csslint;
 
   css-html-js-minify = with python3Packages; toPythonApplication css-html-js-minify;
 
