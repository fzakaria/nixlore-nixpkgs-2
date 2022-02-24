From: "Niko Strijbol" <strijbol.niko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gramps: disable strictDeps
Date: Thu, 24 Feb 2022 19:40:05 +0000
Message-ID: <161708.patch.5f7a91e49ba6@nixpkgs.nixlore.dev>
In-Reply-To: <161708@nixpkgs.nixlore.dev>
References: <161708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161708/commits/5f7a91e49ba6aca334be410e94f1153aa177e5ff
X-GitHub-Login: niknetniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a crash when opening file pickers in KDE.
See #149812 and #56943.
See https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks-gobject-introspection
---
 pkgs/applications/misc/gramps/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/misc/gramps/default.nix b/pkgs/applications/misc/gramps/default.nix
index 531ce4237371..7365d297e3b8 100644
--- a/pkgs/applications/misc/gramps/default.nix
+++ b/pkgs/applications/misc/gramps/default.nix
@@ -55,6 +55,10 @@ in buildPythonApplication rec {
     runHook postInstall
   '';
 
+  # https://github.com/NixOS/nixpkgs/issues/149812
+  # https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks-gobject-introspection
+  strictDeps = false;
+
   meta = with lib; {
     description = "Genealogy software";
     homepage = "https://gramps-project.org";
