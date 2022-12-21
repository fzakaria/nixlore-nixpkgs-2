From: "Nicole Prindle" <nprindle18@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdf-quench: fix "Namespace Gtk not available"
Date: Wed, 21 Dec 2022 13:29:25 +0000
Message-ID: <207099.patch.5d467af24630@nixpkgs.nixlore.dev>
In-Reply-To: <207099@nixpkgs.nixlore.dev>
References: <207099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207099/commits/5d467af24630215f34833f1717fe2943644d2dea
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pdf-quench previously failed at runtime with "ValueError: Namespace Gtk
not available". This moves `gobject-introspection` to nativeBuildInputs,
which fixes the error.

(cherry picked from commit ee958a33f29c50345a5068a9f851729b7477ebb7)
---
 pkgs/applications/misc/pdf-quench/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/pdf-quench/default.nix b/pkgs/applications/misc/pdf-quench/default.nix
index 4255127b3dfe..0245fadb171a 100644
--- a/pkgs/applications/misc/pdf-quench/default.nix
+++ b/pkgs/applications/misc/pdf-quench/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, pkgs, python3, wrapGAppsHook}:
+{ lib, fetchFromGitHub, pkgs, python3, wrapGAppsHook, gobject-introspection }:
 
 python3.pkgs.buildPythonApplication {
   pname = "pdf-quench";
@@ -11,10 +11,9 @@ python3.pkgs.buildPythonApplication {
     sha256 = "1rp9rlwr6rarcsxygv5x2c5psgwl6r69k0lsgribgyyla9cf2m7n";
   };
 
-  nativeBuildInputs = [ wrapGAppsHook ];
+  nativeBuildInputs = [ wrapGAppsHook gobject-introspection ];
   buildInputs = with pkgs; [
     gtk3
-    gobject-introspection
     goocanvas2
     poppler_gi
   ];
