From: "Trolli Schmittlauch" <t.schmittlauch+nixos@orlives.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpodder: disable strictDeps to fix file manager crash
Date: Tue, 27 Jul 2021 21:31:19 +0000
Message-ID: <131738.patch.831b274331ae@nixpkgs.nixlore.dev>
In-Reply-To: <131738@nixpkgs.nixlore.dev>
References: <131738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131738/commits/831b274331aebaa42923f40ddc8e09eee3c8e392
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see #56943 for underlying root issue

fixes #131558
---
 pkgs/applications/audio/gpodder/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/audio/gpodder/default.nix b/pkgs/applications/audio/gpodder/default.nix
index 681c6ffe2810..2e1f3e1b3b58 100644
--- a/pkgs/applications/audio/gpodder/default.nix
+++ b/pkgs/applications/audio/gpodder/default.nix
@@ -35,6 +35,11 @@ python3Packages.buildPythonApplication rec {
     gnome.adwaita-icon-theme
   ];
 
+  # as of 2021-07, the gobject-introspection setup hook does not
+  # work with `strictDeps` enabled, thus for proper `wrapGAppsHook`
+  # it needs to be disabled explicitly. https://github.com/NixOS/nixpkgs/issues/56943
+  strictDeps = false;
+
   checkInputs = with python3Packages; [
     coverage minimock
   ];
