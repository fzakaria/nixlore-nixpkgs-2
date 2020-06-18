From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] systemd: apply patch for CVE-2020-13776
Date: Thu, 18 Jun 2020 16:50:41 +0000
Message-ID: <91048.c646165409@nixpkgs.nixlore.dev>
In-Reply-To: <91048@nixpkgs.nixlore.dev>
References: <91048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91048#issuecomment-646165409
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's add the passthru tests:
``` diff
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 3235fb3b95c..3cf62261bd9 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -7,6 +7,7 @@
 , gettext, docbook_xsl, docbook_xml_dtd_42, docbook_xml_dtd_45
 , ninja, meson, python3Packages, glibcLocales
 , patchelf
+, nixosTests
 , substituteAll
 , getent
 , buildPackages
@@ -295,7 +296,12 @@ in stdenv.mkDerivation {
   # in a backwards-incompatible way.  If the interface version of two
   # systemd builds is the same, then we can switch between them at
   # runtime; otherwise we can't and we need to reboot.
-  passthru.interfaceVersion = 2;
+  passthru = {
+    interfaceVersion = 2;
+    tests = {
+      main = nixosTests.systemd;
+    };
+  };
 
   meta = with stdenv.lib; {
     homepage = "https://www.freedesktop.org/wiki/Software/systemd/";
```
[Edit]: my bad, this is on 20.03 ><
