From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shared-mime-info: 1.13.1 -> 2.1
Date: Mon, 07 Jun 2021 10:23:41 +0000
Message-ID: <126050.c855806629@nixpkgs.nixlore.dev>
In-Reply-To: <126050@nixpkgs.nixlore.dev>
References: <126050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126050#issuecomment-855806629
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comparing the outputs of the old and new package, you probably need to run `update-mime-database` since there is ton of missing files.

Network also is not needed, you just need the appropriate dependencies (`docbook_xml_dtd_412` and `docbook-xsl-nons`). But even if we build it, it is not actually installed so it is probably useless.

Lastly, could you please add freedesktop team to maintainers,

```patch
diff --git a/pkgs/data/misc/shared-mime-info/default.nix b/pkgs/data/misc/shared-mime-info/default.nix
index fefb7355ba3..63713d03e6d 100644
--- a/pkgs/data/misc/shared-mime-info/default.nix
+++ b/pkgs/data/misc/shared-mime-info/default.nix
@@ -1,4 +1,5 @@
-{ lib, stdenv
+{ stdenv
+, lib
 , fetchurl
 , fetchpatch
 , meson
@@ -20,6 +21,15 @@ stdenv.mkDerivation rec {
     sha256 = "0qw59rixlilrfzz730c55y8wzsbp7qzpn469yb83bs44vpy0rm5j";
   };
 
+  patches = [
+    # xmlto is only used for building spec, which is not installed anyway.
+    (fetchpatch {
+      name = "xmlto-optional.patch";
+      url = "https://gitlab.freedesktop.org/xdg/shared-mime-info/-/merge_requests/110.patch";
+      sha256 = "0p5gxlcmn8ji5bc7pd105s1halqwa1d28lfx9yj43rn6mav7allx";
+    })
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
@@ -35,18 +45,15 @@ stdenv.mkDerivation rec {
     glib
   ];
 
-  # using xmlto involves using the network
-  patches = [(fetchpatch {
-    name = "xmlto-optional.patch";
-    url = "https://gitlab.freedesktop.org/xdg/shared-mime-info/-/merge_requests/110.patch";
-    sha256 = "0p5gxlcmn8ji5bc7pd105s1halqwa1d28lfx9yj43rn6mav7allx";
-  })];
+  mesonFlags = [
+    "-Dupdate-mimedb=true"
+  ];
 
   meta = with lib; {
     description = "A database of common MIME types";
     homepage = "http://freedesktop.org/wiki/Software/shared-mime-info";
     license = licenses.gpl2Plus;
     platforms = platforms.unix;
-    maintainers = [ maintainers.mimame ];
+    maintainers = teams.freedesktop.members ++ [ maintainers.mimame ];
   };
 }
```
