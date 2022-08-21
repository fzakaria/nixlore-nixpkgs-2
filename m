From: "samhh" <samhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] piper: 0.5.1 -> 0.7
Date: Sun, 21 Aug 2022 16:04:14 +0000
Message-ID: <187758.c1221573987@nixpkgs.nixlore.dev>
In-Reply-To: <187758@nixpkgs.nixlore.dev>
References: <187758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187758#issuecomment-1221573987
X-GitHub-Login: samhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 0.6 diff above fails without ratbagd with:
```
Program ratbagd found: NO

meson.build:20:4: ERROR: Program 'ratbagd' not found or not executable
```
---

An attempted 0.7 atop that fails like so (appstream change made for a similar reason to ratbagd and flake8 - meson dependency checks I'm unfamiliar with):
```diff
commit 01fe406347c765f9a47c6200f7aeeca22ae7a3f5
Author: Sam A. Horvath-Hunt <hello@samhh.com>
Date:   Sun Aug 21 16:07:52 2022 +0100

    WIP

diff --git a/pkgs/os-specific/linux/piper/default.nix b/pkgs/os-specific/linux/piper/default.nix
index 3a8133b3c4e..dc25d3c8e74 100644
--- a/pkgs/os-specific/linux/piper/default.nix
+++ b/pkgs/os-specific/linux/piper/default.nix
@@ -1,10 +1,10 @@
 { lib, meson, ninja, pkg-config, gettext, fetchFromGitHub, python3
-, wrapGAppsHook, gtk3, glib, desktop-file-utils, appstream-glib, gnome
+, wrapGAppsHook, gtk3, glib, desktop-file-utils, appstream, gnome
 , gobject-introspection, librsvg, libratbag }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "piper";
-  version = "0.6";
+  version = "0.7";
 
   format = "other";
 
@@ -12,11 +12,11 @@ python3.pkgs.buildPythonApplication rec {
     owner  = "libratbag";
     repo   = "piper";
     rev    =  version;
-    sha256 = "02x4d4n0078slj2pl0rvgayrrxvna6y6vj8fxfamvazsh5xyfzwk";
+    sha256 = "0jsvfy0ihdcgnqljfgs41lys1nlz18qvsa0a8ndx3pyr41f8w8wf";
   };
 
   nativeBuildInputs = [
-    meson ninja gettext pkg-config wrapGAppsHook desktop-file-utils appstream-glib gobject-introspection libratbag python3.pkgs.flake8
+    meson ninja gettext pkg-config wrapGAppsHook desktop-file-utils appstream gobject-introspection libratbag python3.pkgs.flake8
   ];
   buildInputs = [
     gtk3 glib gnome.adwaita-icon-theme python3 librsvg

```
```
Configuring piper.gresource.xml with command

data/meson.build:60:0: ERROR: Could not execute command "/build/source/data/generate-piper-gresource.xml.py /build/source/data/piper.gresource.xml.in /build/source/build/data/piper.gresource.xml /build/source/data/svgs".
```
---

Do we want to disable `enable_runtime_dependency_checks` and possibly `enable_tests` in [meson.build](https://github.com/libratbag/piper/blob/7f9834cc5901f790a596bae61e3eb81e63d7c2bd/meson.build)?
