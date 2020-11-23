From: "Pamplemousse" <xav.maso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] security-wordlists: Run `nixpkgs-fmt`
Date: Mon, 23 Nov 2020 22:26:33 +0000
Message-ID: <104712.patch.aae7e4d0fdf7@nixpkgs.nixlore.dev>
In-Reply-To: <104712@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712/commits/aae7e4d0fdf7b7fca3fbe08b5f7e90a9961e96d4
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Pamplemousse <xav.maso@gmail.com>
---
 pkgs/tools/security/wordlists/default.nix   | 29 +++++++++++----------
 pkgs/tools/security/wordlists/dirbuster.nix |  3 ++-
 pkgs/tools/security/wordlists/nmap.nix      | 13 ++++-----
 pkgs/tools/security/wordlists/rockyou.nix   | 15 ++++++-----
 4 files changed, 32 insertions(+), 28 deletions(-)

diff --git a/pkgs/tools/security/wordlists/default.nix b/pkgs/tools/security/wordlists/default.nix
index 863e505d30f9..9561f6300f25 100644
--- a/pkgs/tools/security/wordlists/default.nix
+++ b/pkgs/tools/security/wordlists/default.nix
@@ -6,26 +6,26 @@
 }:
 
 let
-  _wordlistData =
-    [ { name = "dirbuster"; expressionPath = ./dirbuster.nix; }
-      { name = "nmap"; expressionPath = ./nmap.nix; needsPackage = true; }
-      { name = "rockyou"; expressionPath = ./rockyou.nix; }
-      { name = "seclists"; expressionPath = ./seclists.nix; }
-      { name = "wfuzz"; expressionPath = ./wfuzz.nix; needsPackage = true; }
-    ];
+  _wordlistData = [
+    { name = "dirbuster"; expressionPath = ./dirbuster.nix; }
+    { name = "nmap"; expressionPath = ./nmap.nix; needsPackage = true; }
+    { name = "rockyou"; expressionPath = ./rockyou.nix; }
+    { name = "seclists"; expressionPath = ./seclists.nix; }
+    { name = "wfuzz"; expressionPath = ./wfuzz.nix; needsPackage = true; }
+  ];
 
   scopedWordlists = lib.makeScope pkgs.newScope (self: with self;
     let _packageWithLinkCommandFrom = acc: datum:
       # Some wordlists are based on an already existing `nixpkgs` package; Pass it as parameter of the expression.
-      let parameters = {}
+      let parameters = { }
         // lib.optionalAttrs ((builtins.elem "needsPackage" (builtins.attrNames datum)) && datum.needsPackage) { ${datum.name} = pkgs.${datum.name}; };
       in
-        let p = callPackage datum.expressionPath parameters;
-        in acc // { ${datum.name} = p; };
-    in builtins.foldl' _packageWithLinkCommandFrom {} _wordlistData
+      let p = callPackage datum.expressionPath parameters;
+      in acc // { ${datum.name} = p; };
+    in builtins.foldl' _packageWithLinkCommandFrom { } _wordlistData
   );
-
-in let
+in
+let
   packageConstructor = wordlistPackages:
     symlinkJoin rec {
       pname = "security-wordlists";
@@ -62,7 +62,8 @@ in let
         maintainers = with maintainers; [ pamplemousse ];
       };
     };
-in {
+in
+{
   pkgs = scopedWordlists;
   withLists = f: packageConstructor (f scopedWordlists);
 }
diff --git a/pkgs/tools/security/wordlists/dirbuster.nix b/pkgs/tools/security/wordlists/dirbuster.nix
index 0e7ee76a0a78..f1e8e3a01976 100644
--- a/pkgs/tools/security/wordlists/dirbuster.nix
+++ b/pkgs/tools/security/wordlists/dirbuster.nix
@@ -5,7 +5,8 @@
 let
   version = "1.0-RC1";
 
-in fetchzip rec {
+in
+fetchzip rec {
   name = "DirBuster-${version}";
 
   url = "mirror://sourceforge/dirbuster/DirBuster%20%28jar%20%2B%20lists%29/${version}/${name}.zip";
diff --git a/pkgs/tools/security/wordlists/nmap.nix b/pkgs/tools/security/wordlists/nmap.nix
index e551ccbf2f97..6fe14820988a 100644
--- a/pkgs/tools/security/wordlists/nmap.nix
+++ b/pkgs/tools/security/wordlists/nmap.nix
@@ -8,12 +8,13 @@ stdenv.mkDerivation {
   pname = "nmap";
   version = "unstable-2020-10-19";
 
-  src = fetchFromGitHub {
-    owner = "nmap";
-    repo = "nmap";
-    rev = "0b49f7f933577a1904f232bfc2d347553ed22860";
-    sha256 = "sha256-rA6cd9K2uX8EfByTJ2u2/48U4SqD9IGs+3CLlfgxHE0=";
-  } + "/nselib/data/passwords.lst";
+  src = fetchFromGitHub
+    {
+      owner = "nmap";
+      repo = "nmap";
+      rev = "0b49f7f933577a1904f232bfc2d347553ed22860";
+      sha256 = "sha256-rA6cd9K2uX8EfByTJ2u2/48U4SqD9IGs+3CLlfgxHE0=";
+    } + "/nselib/data/passwords.lst";
 
   dontUnpack = true;
 
diff --git a/pkgs/tools/security/wordlists/rockyou.nix b/pkgs/tools/security/wordlists/rockyou.nix
index 2c0098e3d75b..f4cd545fb228 100644
--- a/pkgs/tools/security/wordlists/rockyou.nix
+++ b/pkgs/tools/security/wordlists/rockyou.nix
@@ -7,13 +7,14 @@ stdenv.mkDerivation rec {
   pname = "rockyou";
   version = "0.3-1kali3";
 
-  src = fetchFromGitLab {
-    group = "kalilinux";
-    owner = "packages";
-    repo = "wordlists";
-    rev = "debian/${version}";
-    sha256 = "sha256-viOd8iKLTiHrPF0azICp/F16JrPUfo4kbcGUPD2/cRs=";
-  } + "/rockyou.txt.gz";
+  src = fetchFromGitLab
+    {
+      group = "kalilinux";
+      owner = "packages";
+      repo = "wordlists";
+      rev = "debian/${version}";
+      sha256 = "sha256-viOd8iKLTiHrPF0azICp/F16JrPUfo4kbcGUPD2/cRs=";
+    } + "/rockyou.txt.gz";
 
   unpackCmd = ''
     mkdir src
