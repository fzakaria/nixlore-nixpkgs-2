From: "Pamplemousse" <xav.maso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] security-wordlists: Refactoring
Date: Mon, 23 Nov 2020 22:26:31 +0000
Message-ID: <104712.patch.b92ec9a227ce@nixpkgs.nixlore.dev>
In-Reply-To: <104712@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712/commits/b92ec9a227ce29bbf8065b12f2b559139baa248c
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `symlinkJoin` instead of managing the links manually.

Signed-off-by: Pamplemousse <xav.maso@gmail.com>
---
 pkgs/tools/security/wordlists/default.nix   | 20 +++++++-------------
 pkgs/tools/security/wordlists/dirbuster.nix |  5 +----
 pkgs/tools/security/wordlists/nmap.nix      |  9 ++-------
 pkgs/tools/security/wordlists/rockyou.nix   |  9 ++-------
 pkgs/tools/security/wordlists/seclists.nix  | 11 +++--------
 pkgs/tools/security/wordlists/wfuzz.nix     |  9 ++-------
 6 files changed, 17 insertions(+), 46 deletions(-)

diff --git a/pkgs/tools/security/wordlists/default.nix b/pkgs/tools/security/wordlists/default.nix
index 738b9abc005c..863e505d30f9 100644
--- a/pkgs/tools/security/wordlists/default.nix
+++ b/pkgs/tools/security/wordlists/default.nix
@@ -1,7 +1,7 @@
 { lib
 , pkgs
 , runtimeShell
-, stdenv
+, symlinkJoin
 , tree
 }:
 
@@ -24,28 +24,22 @@ let
         in acc // { ${datum.name} = p; };
     in builtins.foldl' _packageWithLinkCommandFrom {} _wordlistData
   );
-in let
-  # Given an array of wordlist packages,
-  # return an array of bash commands to create symlinks to the files shared by each package.
-  allLinksCommandFor = wordlistPackages:
-    lib.concatStringsSep "\n" (builtins.map (x: "ln -s ${x}/share/${x.passthru.shared} $out/share/${x.passthru.shared}") wordlistPackages);
 
 in let
   packageConstructor = wordlistPackages:
-    stdenv.mkDerivation rec {
+    symlinkJoin rec {
       pname = "security-wordlists";
       version = "unstable-2020-11-23";
 
-      dontUnpack = true;
+      name = "${pname}-${version}";
 
-      propagatedBuildInputs = [ tree ];
+      paths = wordlistPackages;
 
-      installPhase = ''
-        # Create the links to the requested wordlists.
-        mkdir -p $out/share
+      dontUnpack = true;
 
-        ${allLinksCommandFor wordlistPackages}
+      propagatedBuildInputs = [ tree ];
 
+      postBuild = ''
         # Create a command to show the location of the links.
         mkdir -p $out/bin
         cat >> $out/bin/wordlists << __EOF__
diff --git a/pkgs/tools/security/wordlists/dirbuster.nix b/pkgs/tools/security/wordlists/dirbuster.nix
index a869f1c2b0f2..0e7ee76a0a78 100644
--- a/pkgs/tools/security/wordlists/dirbuster.nix
+++ b/pkgs/tools/security/wordlists/dirbuster.nix
@@ -3,7 +3,6 @@
 }:
 
 let
-  shared = "dirbuster";
   version = "1.0-RC1";
 
 in fetchzip rec {
@@ -14,11 +13,9 @@ in fetchzip rec {
 
   postFetch = ''
     mkdir -p $out/share/dirbuster
-    unzip -j $downloadedFile ${name}/directory-list-\*.txt -d $out/share/${shared}
+    unzip -j $downloadedFile ${name}/directory-list-\*.txt -d $out/share/dirbuster
   '';
 
-  passthru = { inherit shared; };
-
   meta = with lib; {
     homepage = "https://sourceforge.net/projects/dirbuster/";
     license = licenses.cc-by-nc-sa-30;
diff --git a/pkgs/tools/security/wordlists/nmap.nix b/pkgs/tools/security/wordlists/nmap.nix
index d7a698220eaa..e551ccbf2f97 100644
--- a/pkgs/tools/security/wordlists/nmap.nix
+++ b/pkgs/tools/security/wordlists/nmap.nix
@@ -4,10 +4,7 @@
 , stdenv
 }:
 
-let
-  shared = "nmap.lst";
-
-in stdenv.mkDerivation {
+stdenv.mkDerivation {
   pname = "nmap";
   version = "unstable-2020-10-19";
 
@@ -21,11 +18,9 @@ in stdenv.mkDerivation {
   dontUnpack = true;
 
   installPhase = ''
-    install -m 444 -D $src $out/share/${shared}
+    install -m 444 -D $src $out/share/nmap.lst
   '';
 
-  passthru = { inherit shared; };
-
   meta = with lib; {
     inherit (nmap.meta) homepage license;
     maintainers = with maintainers; [ pamplemousse ];
diff --git a/pkgs/tools/security/wordlists/rockyou.nix b/pkgs/tools/security/wordlists/rockyou.nix
index 58b94a867385..2c0098e3d75b 100644
--- a/pkgs/tools/security/wordlists/rockyou.nix
+++ b/pkgs/tools/security/wordlists/rockyou.nix
@@ -3,10 +3,7 @@
 , stdenv
 }:
 
-let
-  shared = "rockyou.txt";
-
-in stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "rockyou";
   version = "0.3-1kali3";
 
@@ -24,11 +21,9 @@ in stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
-    install -m 444 -D rockyou.txt $out/share/${shared}
+    install -m 444 -D rockyou.txt $out/share/rockyou.txt
   '';
 
-  passthru = { inherit shared; };
-
   meta = with lib; {
     license = "unknown";
     maintainers = with maintainers; [ pamplemousse ];
diff --git a/pkgs/tools/security/wordlists/seclists.nix b/pkgs/tools/security/wordlists/seclists.nix
index 114d0de0a4ae..ecad65c23995 100644
--- a/pkgs/tools/security/wordlists/seclists.nix
+++ b/pkgs/tools/security/wordlists/seclists.nix
@@ -3,10 +3,7 @@
 , stdenv
 }:
 
-let
-  shared = "SecLists";
-
-in stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "SecLists";
   version = "unstable-2020-11-11";
 
@@ -20,12 +17,10 @@ in stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p $out/share/SecLists
     cp -R Discovery Fuzzing IOCs Miscellaneous Passwords Pattern-Matching Payloads Usernames Web-Shells \
-      $out/share/${shared}
-    find $out/share/${shared} -name "*.md" -delete
+      $out/share/SecLists
+    find $out/share/SecLists -name "*.md" -delete
   '';
 
-  passthru = { inherit shared; };
-
   meta = with lib; {
     homepage = "https://github.com/danielmiessler/SecLists";
     license = licenses.mit;
diff --git a/pkgs/tools/security/wordlists/wfuzz.nix b/pkgs/tools/security/wordlists/wfuzz.nix
index 78f9c95d28d9..6f40cabd7151 100644
--- a/pkgs/tools/security/wordlists/wfuzz.nix
+++ b/pkgs/tools/security/wordlists/wfuzz.nix
@@ -3,10 +3,7 @@
 , wfuzz
 }:
 
-let
-  shared = "wfuzz";
-
-in stdenv.mkDerivation {
+stdenv.mkDerivation {
   pname = "wfuzz";
   inherit (wfuzz) version;
 
@@ -14,11 +11,9 @@ in stdenv.mkDerivation {
 
   installPhase = ''
     mkdir -p $out/share
-    cp -R "$src/" "$out/share/${shared}"
+    cp -R "$src/" "$out/share/wfuzz"
   '';
 
-  passthru = { inherit shared; };
-
   meta = with lib; {
     inherit (wfuzz.meta) license homepage;
     maintainers = with maintainers; [ pamplemousse ];
