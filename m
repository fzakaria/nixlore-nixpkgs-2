From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] libxml2: use autoreconfHook
Date: Sun, 20 Feb 2022 14:41:50 +0000
Message-ID: <161071.patch.9c57fa9fc1de@nixpkgs.nixlore.dev>
In-Reply-To: <161071@nixpkgs.nixlore.dev>
References: <161071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161071/commits/9c57fa9fc1de613bcc03ac1676ae1792942a0f9b
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid stale autotools files and allow building from git easily.
---
 pkgs/development/libraries/libxml2/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
index ab9b2aea2900..64c10d0a7f5b 100644
--- a/pkgs/development/libraries/libxml2/default.nix
+++ b/pkgs/development/libraries/libxml2/default.nix
@@ -3,6 +3,8 @@
 , fetchurl
 , fetchpatch
 , zlib
+, pkg-config
+, autoreconfHook
 , xz
 , libintl
 , python
@@ -55,6 +57,11 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+  ];
+
   buildInputs = lib.optionals pythonSupport [
     python
   ] ++ lib.optionals (pythonSupport && python?isPy2 && python.isPy2) [
