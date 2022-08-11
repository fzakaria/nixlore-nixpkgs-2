From: "Gabriel Arazas" <foo.dogsquared@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-frog: propagate `gi` for pygobject
Date: Thu, 11 Aug 2022 06:48:16 +0000
Message-ID: <186056.patch.c55e22f6adfa@nixpkgs.nixlore.dev>
In-Reply-To: <186056@nixpkgs.nixlore.dev>
References: <186056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186056/commits/c55e22f6adfa6ee1f538566a846e9e320d91c927
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gnome-frog/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/gnome-frog/default.nix b/pkgs/applications/misc/gnome-frog/default.nix
index 0d8a658f3ea9..8f5cc39e728e 100644
--- a/pkgs/applications/misc/gnome-frog/default.nix
+++ b/pkgs/applications/misc/gnome-frog/default.nix
@@ -53,9 +53,12 @@ python3Packages.buildPythonApplication rec {
     wrapGAppsHook4
   ];
 
+  propagatedNativeBuildInputs = [
+    gobject-introspection
+  ];
+
   buildInputs = [
     librsvg
-    gobject-introspection
     libnotify
     libadwaita
     libportal
