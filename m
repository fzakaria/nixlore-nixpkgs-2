From: "dan4ik" <6057430gu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] yandex-browser: fix default.nix
Date: Fri, 02 Jul 2021 05:41:02 +0000
Message-ID: <128940.patch.7baf0f50bacd@nixpkgs.nixlore.dev>
In-Reply-To: <128940@nixpkgs.nixlore.dev>
References: <128940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128940/commits/7baf0f50bacd8bf66c436292decac3325cac718a
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/yandex-browser/default.nix        | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
index fa02239277c6..ca4357a8038d 100644
--- a/pkgs/applications/networking/browsers/yandex-browser/default.nix
+++ b/pkgs/applications/networking/browsers/yandex-browser/default.nix
@@ -48,16 +48,12 @@
 , at-spi2-core
 }:
 
-let
-  mirror = "http://repo.yandex.ru/yandex-browser/deb/pool/main/y";
-in
-
 stdenv.mkDerivation rec {
   pname = "yandex-browser";
   version = "21.5.3.753-1";
 
   src = fetchurl {
-    url = "${mirror}/${pname}/${pname}_${version}_amd64.deb";
+    url = "http://repo.yandex.ru/yandex-browser/deb/pool/main/y/${pname}/${pname}_${version}_amd64.deb";
     sha256 = "sha256-sI2p/fCaruUJ3qPMyy+12Bh5I1SH8m7sYX5yDex2rwg=";
   };
 
@@ -134,6 +130,6 @@ stdenv.mkDerivation rec {
     homepage = "https://browser.yandex.ru/";
     license = licenses.unfree;
     maintainers = with maintainers; [ dan4ik605743 ];
-    platforms = platforms.linux;
+    platforms = [ "x86_64-linux" ];
   };
 }
