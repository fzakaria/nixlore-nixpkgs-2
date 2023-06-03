From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cups: add some key reverse-dependencies to passthru.tests
Date: Sat, 03 Jun 2023 11:53:41 +0000
Message-ID: <235748.patch.6733e1380ffe@nixpkgs.nixlore.dev>
In-Reply-To: <235748@nixpkgs.nixlore.dev>
References: <235748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235748/commits/6733e1380ffe7c26ce69eb3a28f6841b3bf44ee5
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/cups/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/misc/cups/default.nix b/pkgs/misc/cups/default.nix
index e099f1554dd5..5f09dec02a3b 100644
--- a/pkgs/misc/cups/default.nix
+++ b/pkgs/misc/cups/default.nix
@@ -21,6 +21,14 @@
 , nixosTests
 , hostname
 , iconv
+
+# for passthru.tests
+, ghostscript
+, gtk3
+, gtklp
+, python3
+, samba
+, scribus
 }:
 
 stdenv.mkDerivation rec {
@@ -143,6 +151,14 @@ stdenv.mkDerivation rec {
       printing-service
       printing-socket
     ;
+    inherit
+      scribus
+      gtklp
+    ;
+    ghostscript = ghostscript.override { cupsSupport = true; };
+    gtk3 = gtk3.override { cupsSupport = true; };
+    pycups = python3.pkgs.pycups;
+    samba = samba.override { enablePrinting = true; };
   };
 
   doCheck = !stdenv.isDarwin;  # some locale tests fail on darwin
