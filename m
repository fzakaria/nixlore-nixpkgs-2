From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamermm: 1.10.0 -> unstable-2022-05-03
Date: Tue, 03 May 2022 16:21:24 +0000
Message-ID: <171274.rc863952898@nixpkgs.nixlore.dev>
In-Reply-To: <171274.rc863675811@nixpkgs.nixlore.dev>
References: <171274@nixpkgs.nixlore.dev> <171274.rc863675811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171274#discussion_r863952898
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/gstreamermm/default.nix b/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
> @@ -1,26 +1,62 @@
> [...]
>  
> +  GMMPROC_DIR = "${glibmm}/lib/glibmm-2.4/proc";
> +  PERL = (perl.withPackages (p: [ p.XMLParser ])) + "/bin/perl";
> +
> +  # must run before autoreconfPhase
> +  postPatch = ''
> +    autoupdate
> +    sed -i '/^autoreconf /d' autogen.sh

> autoconf will set the wrong prefix
>
> ```
>     Install Prefix:              /usr/local
> ```
That does not make sense at all. AIUI, `autoconf` generates files, it does not set anything. The prefix is set by calling `configure` (in `configurePhase`, since we should run `./autogen.sh` with `NOCONFIGURE=1`).

I would say `autoreconfHook` should only be preferred when `autogen.sh` only contains `autoreconf` call and nothing else.

Either way, the following patch shows the correct prefix for me:

Patch
```patch
--- a/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
+++ b/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
@@ -1,7 +1,9 @@
 { lib
 , stdenv
 , fetchFromGitLab
-, autoreconfHook
+, autoconf
+, automake
+, libtool
 , perl
 , mm-common
 , pkg-config
@@ -28,7 +30,9 @@ stdenv.mkDerivation rec {
   outputs = [ "out" "dev" ];
 
   nativeBuildInputs = [
-    autoreconfHook
+    autoconf
+    automake
+    libtool
     mm-common
     pkg-config
     file
@@ -45,10 +49,7 @@ stdenv.mkDerivation rec {
   GMMPROC_DIR = "${glibmm}/lib/glibmm-2.4/proc";
   PERL = (perl.withPackages (p: [ p.XMLParser ])) + "/bin/perl";
 
-  # must run before autoreconfPhase
-  postPatch = ''
-    autoupdate
-    sed -i '/^autoreconf /d' autogen.sh
+  preConfigure = ''
     NOCONFIGURE=1 ./autogen.sh
   '';
 
```
