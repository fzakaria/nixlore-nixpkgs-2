From: "Sebastien Bariteau" <numkem@numkem.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add missing optional dependencies
Date: Thu, 16 Jul 2020 19:27:11 +0000
Message-ID: <93296.patch.40a4202e8d78@nixpkgs.nixlore.dev>
In-Reply-To: <93296@nixpkgs.nixlore.dev>
References: <93296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93296/commits/40a4202e8d7851805ed5a41172aca1cc7aaa9ccf
X-GitHub-Login: numkem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/ugrep/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/ugrep/default.nix b/pkgs/tools/text/ugrep/default.nix
index e0a4ef287fbe..2ba650a3a00f 100644
--- a/pkgs/tools/text/ugrep/default.nix
+++ b/pkgs/tools/text/ugrep/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, stdenv, pcre2, boost, zlib, lzham }:
+{ stdenv, lib, fetchFromGitHub, boost, bzip2, lzma, lz4, pcre2, zlib }:
 
 stdenv.mkDerivation rec {
   pname = "ugrep";
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "16nr7zq4l2si9pfckfinbqnv94hw51z2qcbygc9x81jbjlvg3003";
   };
 
-  buildInputs = [ pcre2 boost zlib lzham ];
+  buildInputs = [ boost bzip2 lzma lz4 pcre2 zlib ];
 
   meta = with stdenv.lib; {
     description = "Ultra fast grep with interactive query UI";
