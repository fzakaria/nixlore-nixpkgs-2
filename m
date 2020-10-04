From: =?utf-8?q?F=C3=A9lix_Baylac-Jacqu=C3=A9?= <felix@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma-workspace: add systementry sessionmanagement patch
Date: Sun, 04 Oct 2020 18:03:36 +0000
Message-ID: <99582.patch.a054b43e8d4b@nixpkgs.nixlore.dev>
In-Reply-To: <99582@nixpkgs.nixlore.dev>
References: <99582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99582/commits/a054b43e8d4b048d7c124265e542d060de63f3ad
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systemd v246 hides the interface used by KDE to fetch the user session
details. We're applying this commit from 5.19.90 upgrading the
systementry applet to use the new sessionmanagement API.

Because of this API breakage, the "Switch User" item was absent from
the KDE application laucher.

See the https://github.com/NixOS/nixpkgs/issues/98141 issue for the
full story.
---
 .../desktops/plasma-5/plasma-workspace/default.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/plasma-5/plasma-workspace/default.nix b/pkgs/desktops/plasma-5/plasma-workspace/default.nix
index 8df146068cf2..7cd0511d2a5d 100644
--- a/pkgs/desktops/plasma-5/plasma-workspace/default.nix
+++ b/pkgs/desktops/plasma-5/plasma-workspace/default.nix
@@ -1,5 +1,5 @@
 {
-  mkDerivation, lib,
+  mkDerivation, lib, fetchpatch,
 
   extra-cmake-modules, kdoctools,
 
@@ -46,6 +46,18 @@ mkDerivation {
   patches = [
     ./0001-startkde.patch
     ./0002-absolute-wallpaper-install-dir.patch
+    ( # Systemd v246 hides the interface used by KDE to fetch the
+      # user session details.
+      # We're applying this commit from 5.19.90 upgrading the
+      # systementry applet to use the new sessionmanagement API.
+      # See https://github.com/NixOS/nixpkgs/issues/98141 for more
+      # details.
+      # /!\ Remove this patch for version >= v5.19.90
+      fetchpatch {
+      name = "0003-port-systementry-to-sessionmanagement-api.patch";
+      url = "https://invent.kde.org/plasma/plasma-workspace/-/commit/05414ed58d43d87d907326636faac53ae2e7bd60.patch";
+      sha256 = "16izfcwxjkdn99j777ywjkzl01iyl542h4hpsbpkckccj7hz8sin";
+    })
   ];
 
   postPatch = ''
