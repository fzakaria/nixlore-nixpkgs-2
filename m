From: "Ionut Nechita" <ionut_n2001@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yandex-browser: 23.3.1.906-1 -> 23.5.1.754-1
Date: Sat, 10 Jun 2023 15:23:03 +0000
Message-ID: <237055.patch.413d8a4f82e2@nixpkgs.nixlore.dev>
In-Reply-To: <237055@nixpkgs.nixlore.dev>
References: <237055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237055/commits/413d8a4f82e252a9bbbab3c4fd8bdde5d1db9e63
X-GitHub-Login: ionutnechita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Description:
 - yandex-browser-beta is updated to:
   23.5.1.754-1

Change-Id: Ib04f630aede75ba3834b2632a1b166a25a53a5c3
Signed-off-by: Ionut Nechita <ionut_n2001@yahoo.com>
---
 .../networking/browsers/yandex-browser/default.nix    | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
index 828fbd5949bd..6708cf630158 100644
--- a/pkgs/applications/networking/browsers/yandex-browser/default.nix
+++ b/pkgs/applications/networking/browsers/yandex-browser/default.nix
@@ -51,11 +51,11 @@
 
 stdenv.mkDerivation rec {
   pname = "yandex-browser";
-  version = "23.3.1.906-1";
+  version = "23.5.1.754-1";
 
   src = fetchurl {
     url = "http://repo.yandex.ru/yandex-browser/deb/pool/main/y/${pname}-beta/${pname}-beta_${version}_amd64.deb";
-    sha256 = "sha256-hQwAHtPUcGSDKD7SmWa8H1f/T4Imu9061tIvenw0KWQ=";
+    sha256 = "sha256-ngtwrq8vDEt39Zd5jpBadouN1V8ly03la69M0AUyhGM=";
   };
 
   nativeBuildInputs = [
@@ -136,12 +136,5 @@ stdenv.mkDerivation rec {
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     maintainers = with maintainers; [ dan4ik605743 ionutnechita ];
     platforms = [ "x86_64-linux" ];
-
-    knownVulnerabilities = [
-      ''
-      Trusts a Russian government issued CA certificate for some websites.
-      See https://habr.com/en/company/yandex/blog/655185/ (Russian) for details.
-      ''
-    ];
   };
 }
