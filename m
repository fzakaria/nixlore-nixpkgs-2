From: "Alexander Shpilkin" <ashpilkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dumpasn1: init at 20210212
Date: Tue, 07 Feb 2023 13:34:38 +0000
Message-ID: <215128.patch.963d49cdfea0@nixpkgs.nixlore.dev>
In-Reply-To: <215128@nixpkgs.nixlore.dev>
References: <215128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215128/commits/963d49cdfea00cc26431180b67f5534d8d78795a
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                         |  5 +++
 pkgs/tools/security/dumpasn1/default.nix | 47 +++++++++++++++++++++
 pkgs/tools/security/dumpasn1/paths.patch | 54 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 4 files changed, 108 insertions(+)
 create mode 100644 pkgs/tools/security/dumpasn1/default.nix
 create mode 100644 pkgs/tools/security/dumpasn1/paths.patch

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 52956e52afa6..c7c7a67f45bd 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -327,6 +327,11 @@ in mkLicense lset) ({
     fullName = "Detection Rule License 1.0";
   };
 
+  dumpasn1 = {
+    fullName = "dumpasn1 License";
+    url = "https://salsa.debian.org/debian/dumpasn1/-/blob/7a10baa8eebcef053c100b27a70e245313611cbb/debian/copyright";
+  };
+
   eapl = {
     fullName = "EPSON AVASYS PUBLIC LICENSE";
     url = "https://avasys.jp/hp/menu000000700/hpg000000603.htm";
diff --git a/pkgs/tools/security/dumpasn1/default.nix b/pkgs/tools/security/dumpasn1/default.nix
new file mode 100644
index 000000000000..ac26c339b9b0
--- /dev/null
+++ b/pkgs/tools/security/dumpasn1/default.nix
@@ -0,0 +1,47 @@
+{ lib, stdenv, fetchFromGitLab, help2man }:
+
+let
+  pname = "dumpasn1";
+  version = "20210212";
+  isCross = stdenv.hostPlatform != stdenv.buildPlatform;
+in
+stdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "debian";
+    repo = pname;
+    rev = "7a10baa8eebcef053c100b27a70e245313611cbb";
+    sha256 = "0a4nhzj30i5d1wqpjrxi1a93x0h19yzf9z2nrb2ri5qy5yc6p1iw";
+  };
+
+  patches = [ ./paths.patch ];
+
+  nativeBuildInputs = lib.optional (!isCross) help2man;
+
+  makefile = "debian/rules";
+  makeFlags = [ "CPPFLAGS=-DPREFIX=$(prefix)" "VER_FULL=${version}" ];
+
+  buildFlags = [ pname ] ++ lib.optional (!isCross) "debian/${pname}.1";
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm 755 -t $out/bin/ ${pname}
+    install -Dm 644 -t $out/share/${pname}/ ${pname}.cfg
+    ${lib.optionalString (!isCross) ''
+    install -Dm 644 -t $out/share/man/man1/ debian/${pname}.1
+    ''}
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = ''
+      ASN.1 object dump program that will dump data encoded using any of the ASN.1
+      encoding rules in a variety of user-specified formats
+    '';
+    homepage = "https://www.cs.auckland.ac.nz/~pgut001/";
+    maintainers = with maintainers; [ alexshpilkin ];
+    license = licenses.dumpasn1;
+  };
+}
diff --git a/pkgs/tools/security/dumpasn1/paths.patch b/pkgs/tools/security/dumpasn1/paths.patch
new file mode 100644
index 000000000000..9925566416ff
--- /dev/null
+++ b/pkgs/tools/security/dumpasn1/paths.patch
@@ -0,0 +1,54 @@
+From c503ef9c68a90f296a85ab908203b23e007066b5 Mon Sep 17 00:00:00 2001
+From: Alexander Shpilkin <ashpilkin@gmail.com>
+Date: Tue, 7 Feb 2023 17:13:16 +0200
+Subject: [PATCH] Set configuration paths for Nix
+
+---
+ debian/dumpasn1.1.in |  2 +-
+ dumpasn1.c           | 17 +----------------
+ 2 files changed, 2 insertions(+), 17 deletions(-)
+
+diff --git a/debian/dumpasn1.1.in b/debian/dumpasn1.1.in
+index 2fc2c6d..d257cef 100644
+--- a/debian/dumpasn1.1.in
++++ b/debian/dumpasn1.1.in
+@@ -4,7 +4,7 @@ ASN.1 encoding rules in a variety of user-specified formats.
+ 
+ [FILES]
+ .ul
+-$HOME/.dumpasn1.cfg, /etc/dumpasn1/dumpasn1.cfg:
++$HOME/.config/dumpasn1/dumpasn1.cfg, $HOME/.dumpasn1.cfg, /etc/dumpasn1/dumpasn1.cfg:
+ 
+ This is the configuration file, it will be searched in this order. It contains
+ OIDs commonly used.
+diff --git a/dumpasn1.c b/dumpasn1.c
+index 9dcf443..64c49cb 100644
+--- a/dumpasn1.c
++++ b/dumpasn1.c
+@@ -430,22 +430,7 @@ static const char *configPaths[] = {
+ #else
+ 
+ static const char *configPaths[] = {
+-  #ifndef DEBIAN
+-	/* Unix absolute paths */
+-	"/usr/bin/", "/usr/local/bin/", "/etc/dumpasn1/",
+-
+-	/* Unix environment-based paths */
+-	"$HOME/", "$HOME/bin/",
+-
+-	/* It's my program, I'm allowed to hardcode in strange paths that no-one
+-	   else uses */
+-	"$HOME/BIN/",
+-  #else
+-	/* Debian has specific places where you're supposed to dump things.  Note
+-	   the dot after $HOME, since config files are supposed to start with a
+-	   dot for Debian */
+-	"$HOME/.", "/etc/dumpasn1/",
+-  #endif /* DEBIAN-specific paths */
++	"$HOME/.config/dumpasn1/", "$HOME/.", "/etc/dumpasn1/", PREFIX "/share/dumpasn1/",
+ 
+ 	/* General environment-based paths */
+ 	"$DUMPASN1_PATH/",
+-- 
+2.38.1
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e9dbadb5d8ec..cc46e19cc291 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6526,6 +6526,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  dumpasn1 = callPackage ../tools/security/dumpasn1 { };
+
   dumptorrent = callPackage ../tools/misc/dumptorrent { };
 
   duo-unix = callPackage ../tools/security/duo-unix { };
