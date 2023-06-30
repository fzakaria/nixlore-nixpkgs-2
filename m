From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gusb: Re-introduce API docs
Date: Fri, 30 Jun 2023 13:30:10 +0000
Message-ID: <240726.patch.cdc986c996d3@nixpkgs.nixlore.dev>
In-Reply-To: <240726@nixpkgs.nixlore.dev>
References: <240726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240726/commits/cdc986c996d388a1688debd29d51140118a62859
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They were removed in 25ed414b2be0e7b9a5adbacc07a198653a72b019.
---
 pkgs/development/libraries/gusb/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gusb/default.nix b/pkgs/development/libraries/gusb/default.nix
index 2b625d43cffc..9ffc49e5588a 100644
--- a/pkgs/development/libraries/gusb/default.nix
+++ b/pkgs/development/libraries/gusb/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   pname = "gusb";
   version = "0.4.6";
 
-  outputs = [ "bin" "out" "dev" ];
+  outputs = [ "bin" "out" "dev" "devdoc" ];
 
   src = fetchFromGitHub {
     owner = "hughsie";
@@ -43,6 +43,10 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
+  depsBuildBuild = [
+    pkg-config
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
@@ -70,6 +74,12 @@ stdenv.mkDerivation rec {
 
   doCheck = false; # tests try to access USB
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    ls -la "$out/share/doc"
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   meta = with lib; {
     description = "GLib libusb wrapper";
     homepage = "https://github.com/hughsie/libgusb";
