From: "zseri" <zseri.devel@ytrizja.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] security-wordlists: Refactoring
Date: Mon, 23 Nov 2020 22:26:34 +0000
Message-ID: <104712.patch.0c0b84b48a64@nixpkgs.nixlore.dev>
In-Reply-To: <104712@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712/commits/0c0b84b48a64c3b24f53410ac4e76326008a63c2
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/wordlists/default.nix   | 98 +++++++++------------
 pkgs/tools/security/wordlists/dirbuster.nix |  6 +-
 pkgs/tools/security/wordlists/nmap.nix      |  4 +-
 pkgs/tools/security/wordlists/rockyou.nix   |  4 +-
 pkgs/tools/security/wordlists/seclists.nix  |  6 +-
 pkgs/tools/security/wordlists/wfuzz.nix     |  1 -
 6 files changed, 50 insertions(+), 69 deletions(-)
 delete mode 100644 pkgs/tools/security/wordlists/wfuzz.nix

diff --git a/pkgs/tools/security/wordlists/default.nix b/pkgs/tools/security/wordlists/default.nix
index 9561f6300f25..4a8a5f6605f5 100644
--- a/pkgs/tools/security/wordlists/default.nix
+++ b/pkgs/tools/security/wordlists/default.nix
@@ -1,69 +1,53 @@
-{ lib
+{ callPackage
+, lib
 , pkgs
 , runtimeShell
 , symlinkJoin
 , tree
+, wfuzz
 }:
 
 let
-  _wordlistData = [
-    { name = "dirbuster"; expressionPath = ./dirbuster.nix; }
-    { name = "nmap"; expressionPath = ./nmap.nix; needsPackage = true; }
-    { name = "rockyou"; expressionPath = ./rockyou.nix; }
-    { name = "seclists"; expressionPath = ./seclists.nix; }
-    { name = "wfuzz"; expressionPath = ./wfuzz.nix; needsPackage = true; }
-  ];
-
-  scopedWordlists = lib.makeScope pkgs.newScope (self: with self;
-    let _packageWithLinkCommandFrom = acc: datum:
-      # Some wordlists are based on an already existing `nixpkgs` package; Pass it as parameter of the expression.
-      let parameters = { }
-        // lib.optionalAttrs ((builtins.elem "needsPackage" (builtins.attrNames datum)) && datum.needsPackage) { ${datum.name} = pkgs.${datum.name}; };
-      in
-      let p = callPackage datum.expressionPath parameters;
-      in acc // { ${datum.name} = p; };
-    in builtins.foldl' _packageWithLinkCommandFrom { } _wordlistData
+  scopedWordlists = lib.makeScope pkgs.newScope (_:
+    {
+      dirbuster = callPackage ./dirbuster.nix { };
+      nmap = callPackage ./nmap.nix { };
+      rockyou = callPackage ./rockyou.nix { };
+      seclists = callPackage ./seclists.nix { };
+      wfuzz = wfuzz.wordlists;
+    }
   );
 in
-let
-  packageConstructor = wordlistPackages:
-    symlinkJoin rec {
-      pname = "security-wordlists";
-      version = "unstable-2020-11-23";
-
-      name = "${pname}-${version}";
-
-      paths = wordlistPackages;
-
-      dontUnpack = true;
-
-      propagatedBuildInputs = [ tree ];
-
-      postBuild = ''
-        # Create a command to show the location of the links.
-        mkdir -p $out/bin
-        cat >> $out/bin/wordlists << __EOF__
-          #!${runtimeShell}
-          ${tree}/bin/tree $out/share
-        __EOF__
-        chmod +x $out/bin/wordlists
-
-        # Create a handy command for easy access to the wordlists.
-        # e.g.: `cat "$(wordlists_path)/rockyou.txt"`, or `ls "$(wordlists_path)/dirbuster"`
-        cat >> $out/bin/wordlists_path << __EOF__
-          #!${runtimeShell}
-          echo $out/share
-        __EOF__
-        chmod +x $out/bin/wordlists_path
-      '';
-
-      meta = with lib; {
-        description = "A collection of wordlists useful for security testing";
-        maintainers = with maintainers; [ pamplemousse ];
-      };
-    };
-in
 {
   pkgs = scopedWordlists;
-  withLists = f: packageConstructor (f scopedWordlists);
+  withLists = f: symlinkJoin rec {
+    pname = "security-wordlists";
+    version = "unstable-2020-11-23";
+
+    name = "${pname}-${version}";
+    paths = f scopedWordlists;
+
+    postBuild = ''
+      # Create a command to show the location of the links.
+      mkdir -p $out/bin
+      cat >> $out/bin/wordlists << __EOF__
+      #!${runtimeShell}
+      ${tree}/bin/tree $out/share
+      __EOF__
+      chmod +x $out/bin/wordlists
+
+      # Create a handy command for easy access to the wordlists.
+      # e.g.: `cat "$(wordlists_path)/rockyou.txt"`, or `ls "$(wordlists_path)/dirbuster"`
+      cat >> $out/bin/wordlists_path << __EOF__
+      #!${runtimeShell}
+      echo $out/share
+      __EOF__
+      chmod +x $out/bin/wordlists_path
+    '';
+
+    meta = with lib; {
+      description = "A collection of wordlists useful for security testing";
+      maintainers = with maintainers; [ pamplemousse ];
+    };
+  };
 }
diff --git a/pkgs/tools/security/wordlists/dirbuster.nix b/pkgs/tools/security/wordlists/dirbuster.nix
index f1e8e3a01976..aa801122300c 100644
--- a/pkgs/tools/security/wordlists/dirbuster.nix
+++ b/pkgs/tools/security/wordlists/dirbuster.nix
@@ -1,6 +1,4 @@
-{ fetchzip
-, lib
-}:
+{ fetchzip, lib }:
 
 let
   version = "1.0-RC1";
@@ -10,7 +8,7 @@ fetchzip rec {
   name = "DirBuster-${version}";
 
   url = "mirror://sourceforge/dirbuster/DirBuster%20%28jar%20%2B%20lists%29/${version}/${name}.zip";
-  sha256 = "sha256-nByEKfhJ5TsZjvL4dTcgrSw0kUUPPVQNJOywdlZwiTo=";
+  sha256 = "nByEKfhJ5TsZjvL4dTcgrSw0kUUPPVQNJOywdlZwiTo=";
 
   postFetch = ''
     mkdir -p $out/share/dirbuster
diff --git a/pkgs/tools/security/wordlists/nmap.nix b/pkgs/tools/security/wordlists/nmap.nix
index 6fe14820988a..7ae2e34de689 100644
--- a/pkgs/tools/security/wordlists/nmap.nix
+++ b/pkgs/tools/security/wordlists/nmap.nix
@@ -1,10 +1,10 @@
 { fetchFromGitHub
 , lib
 , nmap
-, stdenv
+, stdenvNoCC
 }:
 
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   pname = "nmap";
   version = "unstable-2020-10-19";
 
diff --git a/pkgs/tools/security/wordlists/rockyou.nix b/pkgs/tools/security/wordlists/rockyou.nix
index f4cd545fb228..ad485e363471 100644
--- a/pkgs/tools/security/wordlists/rockyou.nix
+++ b/pkgs/tools/security/wordlists/rockyou.nix
@@ -1,9 +1,9 @@
 { fetchFromGitLab
 , lib
-, stdenv
+, stdenvNoCC
 }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "rockyou";
   version = "0.3-1kali3";
 
diff --git a/pkgs/tools/security/wordlists/seclists.nix b/pkgs/tools/security/wordlists/seclists.nix
index ecad65c23995..7b637bfcc370 100644
--- a/pkgs/tools/security/wordlists/seclists.nix
+++ b/pkgs/tools/security/wordlists/seclists.nix
@@ -1,9 +1,9 @@
 { fetchFromGitHub
 , lib
-, stdenv
+, stdenvNoCC
 }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "SecLists";
   version = "unstable-2020-11-11";
 
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     owner = "danielmiessler";
     repo = pname;
     rev = "9f4d672e98a837fb1f3d59095df36b63af6987d1";
-    sha256 = "sha256-EoLX4LmftkUZXbwGHLigbgC5bj23UL72k4li42YRzSs=";
+    sha256 = "EoLX4LmftkUZXbwGHLigbgC5bj23UL72k4li42YRzSs=";
   };
 
   installPhase = ''
diff --git a/pkgs/tools/security/wordlists/wfuzz.nix b/pkgs/tools/security/wordlists/wfuzz.nix
deleted file mode 100644
index c57c9c8598da..000000000000
--- a/pkgs/tools/security/wordlists/wfuzz.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ wfuzz }: wfuzz.wordlists
