From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weather-icons: use mkDerivation & fetchFromGitHub
Date: Tue, 16 Nov 2021 14:03:49 +0000
Message-ID: <146247.patch.78ea588bcb51@nixpkgs.nixlore.dev>
In-Reply-To: <146247@nixpkgs.nixlore.dev>
References: <146247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146247/commits/78ea588bcb51f464c4c00fac8c1086fb741d9933
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/weather-icons/default.nix | 24 ++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/data/fonts/weather-icons/default.nix b/pkgs/data/fonts/weather-icons/default.nix
index a979dca44774..e1dd22a71ede 100644
--- a/pkgs/data/fonts/weather-icons/default.nix
+++ b/pkgs/data/fonts/weather-icons/default.nix
@@ -1,18 +1,24 @@
-{ lib, fetchzip }:
+{ stdenv, lib, fetchFromGitHub }:
 
-let
+stdenv.mkDerivation rec {
+  pname = "weather-icons";
   version = "2.0.12";
-in fetchzip {
-  name = "weather-icons-${version}";
 
-  url = "https://github.com/erikflowers/weather-icons/archive/refs/tags/${version}.zip";
-  sha256 = "sha256-NGPzAloeZa1nCazb+mjAbYw7ZYYDoKpLwcvzg1Ly9oM=";
+  src = fetchFromGitHub {
+    owner = "erikflowers";
+    repo = "weather-icons";
+    rev = version;
+    sha256 = "sha256-0ZFH2awUo4BkTpK1OsWZ4YKczJHo+HHM6ezGBJAmT+U=";
+  };
+
+  installPhase = ''
+    runHook preInstall
 
-  postFetch = ''
     mkdir -p $out/share/fonts
-    unzip -j $downloadedFile weather-icons-${version}/_docs/font-source/weathericons-regular.otf -d $out/share/fonts/opentype
-  '';
+    cp $src/_docs/font-source/weathericons-regular.otf $out/share/fonts/opentype
 
+    runHook postInstall
+  '';
 
   meta = with lib; {
     description = "Weather Icons";
