From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinta: 1.7.1 -> 2.0
Date: Tue, 04 Jan 2022 00:43:31 +0000
Message-ID: <153364.c1004451128@nixpkgs.nixlore.dev>
In-Reply-To: <153364@nixpkgs.nixlore.dev>
References: <153364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153364#issuecomment-1004451128
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And you still need the `GDK_PIXBUF_MODULE_FILE` or SVG icons in the interface will not render on non-contaminated environment (on NixOS, it might be contaminated by https://github.com/NixOS/nixpkgs/blob/c18f3fb561626c7dbc82bd868b1a9c5e132721d9/nixos/modules/services/x11/gdk-pixbuf.nix or by running it in a terminal emulator that has the variable set in a wrapper).

Like this?

```patch
diff --git a/pkgs/applications/graphics/pinta/default.nix b/pkgs/applications/graphics/pinta/default.nix
index b3d2898a10a..94b43a21422 100644
--- a/pkgs/applications/graphics/pinta/default.nix
+++ b/pkgs/applications/graphics/pinta/default.nix
@@ -4,6 +4,7 @@
 , dotnetCorePackages
 , fetchFromGitHub
 , gtk3
+, librsvg
 , installShellFiles
 , makeDesktopItem
 , wrapGAppsHook
@@ -39,6 +40,7 @@ buildDotnetModule rec {
   # in buildDotnetModule first
   preInstall = ''
     gappsWrapperArgs+=(
+      --set GDK_PIXBUF_MODULE_FILE ${librsvg}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache
       --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}"
     )
   '';
```
