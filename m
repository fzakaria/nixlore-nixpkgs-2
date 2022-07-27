From: "Kenji Maillard" <kenji@maillard.blue>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add the release 1.0 of metacoq for coq 8.16
Date: Wed, 27 Jul 2022 14:21:38 +0000
Message-ID: <183106.patch.a1b40785e463@nixpkgs.nixlore.dev>
In-Reply-To: <183106@nixpkgs.nixlore.dev>
References: <183106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183106/commits/a1b40785e4633bd5a3abbdbb7c6f3704099388f0
X-GitHub-Login: kyoDralliam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/metacoq/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/coq-modules/metacoq/default.nix b/pkgs/development/coq-modules/metacoq/default.nix
index 52e10b25c502..268ce247c7d3 100644
--- a/pkgs/development/coq-modules/metacoq/default.nix
+++ b/pkgs/development/coq-modules/metacoq/default.nix
@@ -12,6 +12,7 @@ let
       # { case = "8.13"; out = "1.0-beta2-8.13"; }
       { case = "8.14"; out = "1.0-8.14"; }
       { case = "8.15"; out = "1.0-8.15"; }
+      { case = "8.16"; out = "1.0-8.16"; }
     ] null;
   release = {
     "1.0-beta2-8.11".sha256 = "sha256-I9YNk5Di6Udvq5/xpLSNflfjRyRH8fMnRzbo3uhpXNs=";
@@ -19,6 +20,7 @@ let
     "1.0-beta2-8.13".sha256 = "sha256-IC56/lEDaAylUbMCfG/3cqOBZniEQk8jmI053DBO5l8=";
     "1.0-8.14".sha256 = "sha256-iRnaNeHt22JqxMNxOGPPycrO9EoCVjusR2s0GfON1y0=";
     "1.0-8.15".sha256 = "sha256-8RUC5dHNfLJtJh+IZG4nPTAVC8ZKVh2BHedkzjwLf/k=";
+    "1.0-8.16".sha256 = "sha256-7rkCAN4PNnMgsgUiiLe2TnAliknN75s2SfjzyKCib/o=";
   };
   releaseRev = v: "v${v}";
 
@@ -37,7 +39,7 @@ let
           echo "all:" > all/Makefile
           echo "install:" >> all/Makefile
         '' ;
-      derivation = mkCoqDerivation ({
+      derivation = (mkCoqDerivation ({
         inherit version pname defaultVersion release releaseRev repo owner;
 
         mlPlugin = true;
@@ -72,7 +74,11 @@ let
           maintainers = with maintainers; [ cohencyril ];
         };
       } // optionalAttrs (package != "single")
-        { passthru = genAttrs packages metacoq_; });
+        { passthru = genAttrs packages metacoq_; })
+      ).overrideAttrs (o: {
+        propagatedBuildInputs = o.propagatedBuildInputs ++
+          optional (versionAtLeast o.version "1.0-8.16") coq.ocamlPackages.stdlib-shims;
+      });
     in derivation;
 in
 metacoq_ (if single then "single" else "all")
