From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libmodsecurity: add patch for CVE-2020-15598
Date: Mon, 14 Sep 2020 21:09:28 +0000
Message-ID: <98005.patch.0a220577d488@nixpkgs.nixlore.dev>
In-Reply-To: <98005@nixpkgs.nixlore.dev>
References: <98005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98005/commits/0a220577d488908f8233cec69106fc9bf339e73d
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://coreruleset.org/20200914/cve-2020-15598/
---
 pkgs/tools/security/libmodsecurity/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/libmodsecurity/default.nix b/pkgs/tools/security/libmodsecurity/default.nix
index 3a347d02ef52..5a3d2b9d4afc 100644
--- a/pkgs/tools/security/libmodsecurity/default.nix
+++ b/pkgs/tools/security/libmodsecurity/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig
+{ stdenv, fetchFromGitHub, fetchpatch, autoreconfHook, pkgconfig
 , doxygen, perl, valgrind
 , curl, geoip, libxml2, lmdb, lua, pcre, yajl }:
 
@@ -16,6 +16,14 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoreconfHook pkgconfig doxygen ];
 
+  patches = [
+    (fetchpatch {
+      name = "cve-2020-15598.patch";
+      url = "https://gist.githubusercontent.com/crsgists/0e1f6f7f1bd1f239ded64cecee46a11d/raw/181bc852065e9782367f1dc67c96d4d250e73a46/cve-2020-15598.patch";
+      sha256 = "1bcb12563qkanxq2h5dfrw5vgwgj73midc1cfl7gj443zcqhf3si";
+    })
+  ];
+
   buildInputs = [ perl valgrind curl geoip libxml2 lmdb lua pcre yajl ];
 
   configureFlags = [
