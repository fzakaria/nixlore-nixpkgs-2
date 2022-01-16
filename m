From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yex-lang: minor adjustements
Date: Sun, 16 Jan 2022 15:29:45 +0000
Message-ID: <155229.patch.e262b9fa1955@nixpkgs.nixlore.dev>
In-Reply-To: <155229@nixpkgs.nixlore.dev>
References: <155229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155229/commits/e262b9fa1955e2c9cc27cc152a08a21a0f33b757
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set broken in aarch64-linux because of OfBorg.
---
 .../interpreters/yex-lang/default.nix            | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/yex-lang/default.nix b/pkgs/development/interpreters/yex-lang/default.nix
index 87ffb0df0700..738b73d8e4c8 100644
--- a/pkgs/development/interpreters/yex-lang/default.nix
+++ b/pkgs/development/interpreters/yex-lang/default.nix
@@ -1,24 +1,24 @@
-{ lib, rustPlatform, fetchFromGitHub }:
+{ lib, stdenv, rustPlatform, fetchFromGitHub }:
 
 rustPlatform.buildRustPackage rec {
   pname = "yex-lang";
   version = "unstable-2021-12-25";
 
   src = fetchFromGitHub {
-    owner = "nonamesc";
+    owner = "nonamescm";
     repo = "yex-lang";
     rev = "a97def1431b73b8693700f530ec023f1776eaf83";
-    sha256 = "074x9j0ihjpaghnwywq5zyxfad2h6m57c2i58wkz6chma6vcjk08";
-    fetchSubmodules = true;
+    hash = "sha256-CEzJtlEVMvMnRyUKdko1UDTluv8Fc88tfOpKGIFMnRw=";
   };
 
-  cargoSha256 = "017nszw07gzd2awadasxqyzx4zpb3y6db1zykcixddqxlyg1wwwq";
+  cargoSha256 = "sha256-mHMenqcdt9Yjm/6H1Ywf637Sv8ddq6a4Eu2/A/jX9gQ=";
 
   meta = with lib; {
+    homepage = "https://github.com/nonamesc/yex-lang";
     description = "A cool functional scripting language written in rust";
-    homepage = "https://github.com/yex-lang/yex-lang";
     license = licenses.mit;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.all;
+    maintainers = with maintainers; [ AndersonTorres ];
+    platforms = platforms.unix;
+    broken = stdenv.isAarch64 && stdenv.isLinux;
   };
 }
