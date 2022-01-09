From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.img2pdf: disable tests on aarch64
Date: Sun, 09 Jan 2022 14:55:32 +0000
Message-ID: <154148.patch.954538628724@nixpkgs.nixlore.dev>
In-Reply-To: <154148@nixpkgs.nixlore.dev>
References: <154148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154148/commits/954538628724c3a0521b1d73d36feb769cb83fd0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.mister-muffin.de/josch/img2pdf/issues/128
---
 pkgs/development/python-modules/img2pdf/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/img2pdf/default.nix b/pkgs/development/python-modules/img2pdf/default.nix
index f1a8dcde69e2..9a6a59f6b8d4 100644
--- a/pkgs/development/python-modules/img2pdf/default.nix
+++ b/pkgs/development/python-modules/img2pdf/default.nix
@@ -4,6 +4,7 @@
 , fetchPypi
 , pikepdf
 , pillow
+, stdenv
 , exiftool
 , ghostscript
 , imagemagick
@@ -30,6 +31,9 @@ buildPythonPackage rec {
     pillow
   ];
 
+  # https://gitlab.mister-muffin.de/josch/img2pdf/issues/128
+  doCheck = !stdenv.isAarch64;
+
   checkInputs = [
     exiftool
     ghostscript
