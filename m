From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sabnzbd: 3.7.2 -> 4.0.1
Date: Wed, 03 May 2023 01:27:22 +0000
Message-ID: <229573.patch.6f2f0127cd5f@nixpkgs.nixlore.dev>
In-Reply-To: <229573@nixpkgs.nixlore.dev>
References: <229573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229573/commits/6f2f0127cd5feb908d143a9275df4c9daa93d25c
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sabnzbd/sabnzbd/releases/tag/4.0.0
https://github.com/sabnzbd/sabnzbd/releases/tag/4.0.1
---
 pkgs/servers/sabnzbd/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/sabnzbd/default.nix b/pkgs/servers/sabnzbd/default.nix
index a0a6eb72e743..cc6d31e0fb29 100644
--- a/pkgs/servers/sabnzbd/default.nix
+++ b/pkgs/servers/sabnzbd/default.nix
@@ -1,4 +1,5 @@
-{ lib, stdenv
+{ lib
+, stdenv
 , fetchFromGitHub
 , python3
 , par2cmdline
@@ -10,28 +11,29 @@
 }:
 
 let
-  pythonEnv = python3.withPackages(ps: with ps; [
+  pythonEnv = python3.withPackages (ps: with ps; [
     chardet
     cheetah3
     cherrypy
     cryptography
     configobj
     feedparser
-    sabyenc3
+    sabctools
     puremagic
     guessit
     pysocks
   ]);
   path = lib.makeBinPath [ par2cmdline unrar unzip p7zip ];
-in stdenv.mkDerivation rec {
-  version = "3.7.2";
+in
+stdenv.mkDerivation rec {
+  version = "4.0.1";
   pname = "sabnzbd";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = version;
-    sha256 = "sha256-1gGvdc6TJrkFIrN+TUL/7EejApgpgAQxnQbp8RMknHQ=";
+    hash = "sha256-7g+a0J9AnfowXYRw2JvY5EJ9aOB5IA4Fks84jIAv9Hc=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
