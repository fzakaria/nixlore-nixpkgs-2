From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pystray: Add appindicator support
Date: Sat, 05 Nov 2022 23:00:44 +0000
Message-ID: <199761.r1169512779@nixpkgs.nixlore.dev>
In-Reply-To: <199761@nixpkgs.nixlore.dev>
References: <199761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199761#pullrequestreview-1169512779
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for fixing the appindicator. `jellyfin-mpv-shim` now shows the tray icon and all its menu options work.

-----

I'm getting an error while running `nixpkgs-review` since `libayatana-appindicator-gtk3` is an [alias](https://github.com/NixOS/nixpkgs/blob/6a6b2482438c47c5af1bee65d1d86d854b480762/pkgs/top-level/aliases.nix#L725-L726) of `libayatana-appindicator` and `nixpkgs-review` runs with `allowAliases = false`:
```
error: Function called without required argument "libayatana-appindicator-gtk3" at .../.cache/nixpkgs-review/pr-199761-1/nixpkgs/pkgs/development/python-modules/pystray/default.nix:12
```
```diff
diff --git a/pkgs/development/python-modules/pystray/default.nix b/pkgs/development/python-modules/pystray/default.nix
index 39416d4c0fa..975f940da68 100644
--- a/pkgs/development/python-modules/pystray/default.nix
+++ b/pkgs/development/python-modules/pystray/default.nix
@@ -9,7 +9,7 @@
 , gobject-introspection
 , pygobject3
 , gtk3
-, libayatana-appindicator-gtk3 }:
+, libayatana-appindicator }:
 
 buildPythonPackage rec {
   pname = "pystray";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [ gobject-introspection sphinx ];
-  propagatedBuildInputs = [ pillow xlib six pygobject3 gtk3 libayatana-appindicator-gtk3 ];
+  propagatedBuildInputs = [ pillow xlib six pygobject3 gtk3 libayatana-appindicator ];
   checkInputs = [ xvfb-run ];
 
   checkPhase = ''
```
fixes that error. After that `nixpkgs-review` passes:

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- jellyfin-mpv-shim
- plex-mpv-shim
- python310Packages.pystray
- python39Packages.pystray
