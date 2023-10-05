From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electron: fix GSETTINGS_SCHEMAS_PATH
Date: Thu, 05 Oct 2023 09:58:24 +0000
Message-ID: <259157.patch.6bd4b310f123@nixpkgs.nixlore.dev>
In-Reply-To: <259157@nixpkgs.nixlore.dev>
References: <259157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259157/commits/6bd4b310f1238503e9500a50ddc6cbb4cf5314b0
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/electron/wrapper.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/tools/electron/wrapper.nix b/pkgs/development/tools/electron/wrapper.nix
index 38c2f3fc9066..5ecb0387b6a8 100644
--- a/pkgs/development/tools/electron/wrapper.nix
+++ b/pkgs/development/tools/electron/wrapper.nix
@@ -2,6 +2,10 @@
 , electron-unwrapped
 , wrapGAppsHook
 , makeWrapper
+, gsettings-desktop-schemas
+, glib
+, gtk3
+, gtk4
 }:
 
 stdenv.mkDerivation {
@@ -9,9 +13,14 @@ stdenv.mkDerivation {
   inherit (electron-unwrapped) version;
 
   nativeBuildInputs = [ wrapGAppsHook makeWrapper ];
+  buildInputs = [
+    # needed for GSETTINGS_SCHEMAS_PATH
+    gsettings-desktop-schemas glib gtk3 gtk4
+  ];
   dontWrapGApps = true;
 
   buildCommand = ''
+    gappsWrapperArgsHook
     mkdir -p $out/bin
     makeWrapper "${electron-unwrapped}/libexec/electron/electron" "$out/bin/electron" \
       "''${gappsWrapperArgs[@]}" \
