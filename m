From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pdfpc
Date: Wed, 03 May 2023 13:30:24 +0000
Message-ID: <229616.c1533034480@nixpkgs.nixlore.dev>
In-Reply-To: <229616@nixpkgs.nixlore.dev>
References: <229616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229616#issuecomment-1533034480
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@totoroot you are right, pdfpc/pdfpc@d38edfac63bec54173b4b31eae5c7fb46cd8f714 fixes this. I tried it with this patch on nixpkgs:
~~~diff
 diff --git a/pkgs/applications/misc/pdfpc/default.nix b/pkgs/applications/misc/pdfpc/default.nix
index 5678cef8e1b..cd4f1b6fa7a 100644
--- a/pkgs/applications/misc/pdfpc/default.nix
+++ b/pkgs/applications/misc/pdfpc/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub, cmake, pkg-config, vala, gtk3, libgee
 , poppler, libpthreadstubs, gstreamer, gst-plugins-base, gst-plugins-good, gst-libav, gobject-introspection, wrapGAppsHook
-, qrencode, webkitgtk, discount, json-glib }:
+, qrencode, webkitgtk, discount, json-glib, fetchpatch }:

 stdenv.mkDerivation rec {
   pname = "pdfpc";
@@ -33,6 +33,13 @@ stdenv.mkDerivation rec {
     json-glib
   ];

+  patches = [
+    (fetchpatch {
+      url = "https://github.com/pdfpc/pdfpc/commit/d38edfac63bec54173b4b31eae5c7fb46cd8f714.diff";
+      hash = "sha256-KC2oyzcwU2fUmxaed8qAsKcePwR5KcXgpVdstJg8KmU=";
+    })
+  ];
+
   cmakeFlags = lib.optional stdenv.isDarwin "-DMOVIES=OFF";

   meta = with lib; {
~~~
