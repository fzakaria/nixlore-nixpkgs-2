From: "Pamplemousse" <xav.maso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] security-wordlists: Refactoring
Date: Mon, 23 Nov 2020 22:26:30 +0000
Message-ID: <104712.patch.3eb7d9e3b4f0@nixpkgs.nixlore.dev>
In-Reply-To: <104712@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712/commits/3eb7d9e3b4f0788e422effbd89e1ffb8078778f2
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't pass `pkgs` to expressions, but the relevant specific package.

Signed-off-by: Pamplemousse <xav.maso@gmail.com>
---
 pkgs/tools/security/wordlists/default.nix | 10 +++++++---
 pkgs/tools/security/wordlists/nmap.nix    |  4 ++--
 pkgs/tools/security/wordlists/wfuzz.nix   |  8 ++++----
 3 files changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/security/wordlists/default.nix b/pkgs/tools/security/wordlists/default.nix
index b2fb19006922..738b9abc005c 100644
--- a/pkgs/tools/security/wordlists/default.nix
+++ b/pkgs/tools/security/wordlists/default.nix
@@ -8,15 +8,19 @@
 let
   _wordlistData =
     [ { name = "dirbuster"; expressionPath = ./dirbuster.nix; }
-      { name = "nmap"; expressionPath = ./nmap.nix; }
+      { name = "nmap"; expressionPath = ./nmap.nix; needsPackage = true; }
       { name = "rockyou"; expressionPath = ./rockyou.nix; }
       { name = "seclists"; expressionPath = ./seclists.nix; }
-      { name = "wfuzz"; expressionPath = ./wfuzz.nix; }
+      { name = "wfuzz"; expressionPath = ./wfuzz.nix; needsPackage = true; }
     ];
 
   scopedWordlists = lib.makeScope pkgs.newScope (self: with self;
     let _packageWithLinkCommandFrom = acc: datum:
-        let p = callPackage datum.expressionPath {};
+      # Some wordlists are based on an already existing `nixpkgs` package; Pass it as parameter of the expression.
+      let parameters = {}
+        // lib.optionalAttrs ((builtins.elem "needsPackage" (builtins.attrNames datum)) && datum.needsPackage) { ${datum.name} = pkgs.${datum.name}; };
+      in
+        let p = callPackage datum.expressionPath parameters;
         in acc // { ${datum.name} = p; };
     in builtins.foldl' _packageWithLinkCommandFrom {} _wordlistData
   );
diff --git a/pkgs/tools/security/wordlists/nmap.nix b/pkgs/tools/security/wordlists/nmap.nix
index 4b1e24bc6307..d7a698220eaa 100644
--- a/pkgs/tools/security/wordlists/nmap.nix
+++ b/pkgs/tools/security/wordlists/nmap.nix
@@ -1,6 +1,6 @@
 { fetchFromGitHub
 , lib
-, pkgs
+, nmap
 , stdenv
 }:
 
@@ -27,7 +27,7 @@ in stdenv.mkDerivation {
   passthru = { inherit shared; };
 
   meta = with lib; {
-    inherit (pkgs.nmap.meta) homepage license;
+    inherit (nmap.meta) homepage license;
     maintainers = with maintainers; [ pamplemousse ];
   };
 }
diff --git a/pkgs/tools/security/wordlists/wfuzz.nix b/pkgs/tools/security/wordlists/wfuzz.nix
index 1d42e91ef98e..78f9c95d28d9 100644
--- a/pkgs/tools/security/wordlists/wfuzz.nix
+++ b/pkgs/tools/security/wordlists/wfuzz.nix
@@ -1,6 +1,6 @@
 { lib
-, pkgs
 , stdenv
+, wfuzz
 }:
 
 let
@@ -8,9 +8,9 @@ let
 
 in stdenv.mkDerivation {
   pname = "wfuzz";
-  version = pkgs.wfuzz.version;
+  inherit (wfuzz) version;
 
-  src = pkgs.wfuzz.src + "/wordlist";
+  src = wfuzz.src + "/wordlist";
 
   installPhase = ''
     mkdir -p $out/share
@@ -20,7 +20,7 @@ in stdenv.mkDerivation {
   passthru = { inherit shared; };
 
   meta = with lib; {
-    inherit (pkgs.wfuzz.meta) license homepage;
+    inherit (wfuzz.meta) license homepage;
     maintainers = with maintainers; [ pamplemousse ];
   };
 }
