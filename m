From: "Ionut Nechita" <ionut_n2001@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yandex-browser: 22.1.3.907-1 -> 22.5.0.1879-1
Date: Sat, 15 Oct 2022 13:31:29 +0000
Message-ID: <196138.patch.db42ffdbd5b3@nixpkgs.nixlore.dev>
In-Reply-To: <196138@nixpkgs.nixlore.dev>
References: <196138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196138/commits/db42ffdbd5b36f3441bf2856e7179502b0f3d531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ionut Nechita <ionut_n2001@yahoo.com>
Change-Id: I70fd2e794ce0bc209678646e692b10177d7a7b34
---
 .../networking/browsers/yandex-browser/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
index bc64ac840d20..9161ba3cc643 100644
--- a/pkgs/applications/networking/browsers/yandex-browser/default.nix
+++ b/pkgs/applications/networking/browsers/yandex-browser/default.nix
@@ -50,11 +50,11 @@
 
 stdenv.mkDerivation rec {
   pname = "yandex-browser";
-  version = "22.1.3.907-1";
+  version = "22.5.0.1879-1";
 
   src = fetchurl {
     url = "http://repo.yandex.ru/yandex-browser/deb/pool/main/y/${pname}-beta/${pname}-beta_${version}_amd64.deb";
-    sha256 = "sha256-7dbFqNzZP2CyseK0xD9zcvecIuueZfMy5KgN8gRRLEk=";
+    sha256 = "5cfd6f170e3b4c06ec4c50bd1efae04174b5a6073371e89f9ca3641b6cf7e790";
   };
 
   nativeBuildInputs = [
@@ -117,7 +117,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     cp $TMP/ya/{usr/share,opt} $out/ -R
     substituteInPlace $out/share/applications/yandex-browser-beta.desktop --replace /usr/ $out/
-    ln -sf $out/opt/yandex/browser-beta/yandex_browser $out/bin/yandex-browser
+    ln -sf $out/opt/yandex/browser-beta/yandex_browser $out/bin/yandex-browser-beta
   '';
 
   runtimeDependencies = map lib.getLib [
