From: "sanderhollaar" <sanderhollaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `authenticator-4.1.6`: Failed to retrieve template child
Date: Fri, 17 Feb 2023 18:52:32 +0000
Message-ID: <216770.c1435096952@nixpkgs.nixlore.dev>
In-Reply-To: <216770@nixpkgs.nixlore.dev>
References: <216770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216770#issuecomment-1435096952
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What commit did you build fractal-next from? I’d like to bisect

My first try of fractal-next was about a week ago and it was failing already.

I've tried HEAD and branch `wip/cdavis/update-gtk-rs` (https://gitlab.gnome.org/GNOME/fractal/-/tree/wip/cdavis/update-gtk-rs) although I'm not entlrely sure `version = "967a9c46";`is the correct way to refer to that branch.
```
$ git branch
  main
* wip/cdavis/update-gtk-rs
```
```
$ git reflog
967a9c46 (HEAD -> wip/cdavis/update-gtk-rs, origin/wip/cdavis/update-gtk-rs) HEAD@{0}: checkout: moving from main to wip/cdavis/update-gtk-rs
1715f274 (origin/main, origin/HEAD, main) HEAD@{1}: clone: from https://gitlab.gnome.org/GNOME/fractal.git
```
```
diff --git a/pkgs/applications/networking/instant-messengers/fractal-next/default.nix b/pkgs/applications/networking/instant-messengers/fractal-next/default.nix
index 9203850b638..b765b008121 100644
--- a/pkgs/applications/networking/instant-messengers/fractal-next/default.nix
+++ b/pkgs/applications/networking/instant-messengers/fractal-next/default.nix
@@ -23,7 +23,8 @@

 stdenv.mkDerivation rec {
   pname = "fractal-next";
-  version = "5-alpha1";
+  version = "967a9c46";
+  #version = "HEAD";

   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
index 11d00dfa1c0..8d348364949 100644
--- a/pkgs/development/libraries/gtk/4.x.nix
+++ b/pkgs/development/libraries/gtk/4.x.nix
@@ -63,7 +63,7 @@ in

 stdenv.mkDerivation rec {
   pname = "gtk4";
-  version = "4.8.3";
+  version = "4.9.4";

   outputs = [ "out" "dev" ] ++ lib.optionals x11Support [ "devdoc" ];
   outputBin = "dev";
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {

   src = fetchurl {
     url = "mirror://gnome/sources/gtk/${lib.versions.majorMinor version}/gtk-${version}.tar.xz";
-    sha256 = "s2L5aNCFtNPZNA1NOMcGN33tnVN05pSitrfmKS48unQ=";
+    sha256 = "kaOv1YQB1OXYHjCwjuPxE6R2j/EBQDNqcqMmx3JyvjA=";
   };

   depsBuildBuild = [
   ```
