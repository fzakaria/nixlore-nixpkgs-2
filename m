From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_onlyoffice-bin_7.2.0_=E2=86=92_7.3.3?=
Date: Sat, 17 Jun 2023 05:32:40 +0000
Message-ID: <225249.c1595630308@nixpkgs.nixlore.dev>
In-Reply-To: <225249@nixpkgs.nixlore.dev>
References: <225249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225249#issuecomment-1595630308
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OnlyOffice 7.4.0 is out now  

It can be built with the following modifications, however the ability to install plugins such as `chatGPT` or `lang-tool` is not working, not sure how to resolve that.

```diff
diff --git a/pkgs/applications/office/onlyoffice-bin/default.nix b/pkgs/applications/office/onlyoffice-bin/default.nix
index ba4a75ddfba..1b7709790a5 100644
--- a/pkgs/applications/office/onlyoffice-bin/default.nix
+++ b/pkgs/applications/office/onlyoffice-bin/default.nix
@@ -20,6 +20,7 @@
 , gst_all_1
 , gtk2
 , gtk3
+, libcef
 , libpulseaudio
 , libudev0-shim
 , libdrm
@@ -75,11 +76,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "onlyoffice-desktopeditors";
-  version = "7.2.0";
+  version = "7.4.0";
   minor = null;
   src = fetchurl {
     url = "https://github.com/ONLYOFFICE/DesktopEditors/releases/download/v${version}/onlyoffice-desktopeditors_amd64.deb";
-    sha256 = "sha256-O9gC/b5/eZ1YImuXpEZOJhI1rzCNuFrm5IqablnYo9Y=";
+    sha256 = "sha256-0UYqdU2XGhltRKbT2PURmlgnaAzwdcMAIZ7S8dEeQXk=";
   };
 
   nativeBuildInputs = [
@@ -104,6 +105,7 @@ stdenv.mkDerivation rec {
     gst_all_1.gstreamer
     gtk2
     gtk3
+    libcef
     libpulseaudio
     libdrm
     nspr
```

**EDIT**: the error message I thought was coming from OO was actually a mesa related error, not plugin related.
