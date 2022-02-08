From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packagekit: update to flakes branch
Date: Tue, 08 Feb 2022 15:12:19 +0000
Message-ID: <94055.rc801740247@nixpkgs.nixlore.dev>
In-Reply-To: <94055.rc801730396@nixpkgs.nixlore.dev>
References: <94055@nixpkgs.nixlore.dev> <94055.rc801730396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94055#discussion_r801740247
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/packagekit/default.nix b/pkgs/tools/package-management/packagekit/default.nix
> @@ -1,52 +1,82 @@
> [...]
> +    boost
> +    nix
> +  ];
> +  nativeBuildInputs = [
> +    vala
> +    intltool
> +    pkg-config
> +    gtk-doc

But we can trivially enable it, along with man pages:

```patch
--- a/pkgs/tools/package-management/packagekit/default.nix
+++ b/pkgs/tools/package-management/packagekit/default.nix
@@ -16,6 +16,8 @@
 , ninja
 , nlohmann_json
 , libxslt
+, docbook-xsl-nons
+, docbook_xml_dtd_42
 , libxml2
 , gst_all_1
 , gtk3
@@ -30,7 +32,7 @@ stdenv.mkDerivation rec {
   pname = "packagekit";
   version = "1.2.5pre";
 
-  outputs = [ "out" "dev" ];
+  outputs = [ "out" "dev" "devdoc" ];
 
   src = fetchFromGitHub {
     owner = "hughsie";
@@ -62,6 +64,8 @@ stdenv.mkDerivation rec {
     gtk-doc
     meson
     libxslt
+    docbook-xsl-nons
+    docbook_xml_dtd_42
     libxml2
     ninja
   ];
@@ -73,7 +77,7 @@ stdenv.mkDerivation rec {
     "-Ddbus_services=${placeholder "out"}/share/dbus-1/system-services"
     "-Dsystemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
     "-Dcron=false"
-    "-Dman_pages=false"
+    "-Dgtk_doc=true"
   ]
   ++ lib.optional (!enableBashCompletion) "-Dbash_completion=false"
   ++ lib.optional (!enableCommandNotFound) "-Dbash_command_not_found=false";
```
