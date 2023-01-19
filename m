From: "Alex Griffin" <a@ajgrf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mullvad-vpn: add aarch64-linux support
Date: Thu, 19 Jan 2023 20:10:09 +0000
Message-ID: <211642.patch.3e1e2d08d69a@nixpkgs.nixlore.dev>
In-Reply-To: <211642@nixpkgs.nixlore.dev>
References: <211642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211642/commits/3e1e2d08d69ad1e3468dad0c920b853cf3e29421
X-GitHub-Login: axgfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mullvad-vpn/default.nix        | 23 +++++++++++++++----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/mullvad-vpn/default.nix b/pkgs/applications/networking/mullvad-vpn/default.nix
index 9b1a609d8325..44cef1270326 100644
--- a/pkgs/applications/networking/mullvad-vpn/default.nix
+++ b/pkgs/applications/networking/mullvad-vpn/default.nix
@@ -45,10 +45,23 @@ stdenv.mkDerivation rec {
   pname = "mullvad-vpn";
   version = "2022.5";
 
-  src = fetchurl {
-    url = "https://github.com/mullvad/mullvadvpn-app/releases/download/${version}/MullvadVPN-${version}_amd64.deb";
-    sha256 = "sha256-G3B4kb+ugukYtCVH3HHI43u3n9G0dX6WyYUA3X/sZ+o=";
-  };
+  src =
+    let
+      inherit (stdenv.hostPlatform) system;
+      selectSystem = attrs: attrs.${system} or (throw "Unsupported system: ${system}");
+      suffix = selectSystem {
+        x86_64-linux = "amd64";
+        aarch64-linux = "arm64";
+      };
+      sha256 = selectSystem {
+        x86_64-linux = "sha256-G3B4kb+ugukYtCVH3HHI43u3n9G0dX6WyYUA3X/sZ+o=";
+        aarch64-linux = "sha256-bDenh7OU9RfU6bOMy0GTBMM9KOfiqXxligNVPLcNE3A=";
+      };
+    in
+    fetchurl {
+      url = "https://github.com/mullvad/mullvadvpn-app/releases/download/${version}/MullvadVPN-${version}_${suffix}.deb";
+      inherit sha256;
+    };
 
   nativeBuildInputs = [
     autoPatchelfHook
@@ -90,7 +103,7 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/mullvad/mullvadvpn-app/blob/${version}/CHANGELOG.md";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.gpl3Only;
-    platforms = [ "x86_64-linux" ];
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
     maintainers = with maintainers; [ Br1ght0ne ymarkus ataraxiasjel ];
   };
 
