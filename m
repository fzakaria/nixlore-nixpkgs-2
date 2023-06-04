From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bookletimposer: fix "ValueError: Namespace Gtk not available"
Date: Sun, 04 Jun 2023 21:41:43 +0000
Message-ID: <235974.patch.ab1a55581989@nixpkgs.nixlore.dev>
In-Reply-To: <235974@nixpkgs.nixlore.dev>
References: <235974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235974/commits/ab1a55581989d069a4bbccf2c951d3c48a34f099
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gobject-introspection should be in nativeBuildInputs for the
propagations and the hook to work properly
---
 pkgs/applications/office/bookletimposer/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/office/bookletimposer/default.nix b/pkgs/applications/office/bookletimposer/default.nix
index 806a9f76addf..6bdaf63b771b 100644
--- a/pkgs/applications/office/bookletimposer/default.nix
+++ b/pkgs/applications/office/bookletimposer/default.nix
@@ -25,9 +25,7 @@ python3.pkgs.buildPythonApplication rec {
     ./configdir.patch
   ];
 
-  nativeBuildInputs = [ intltool pandoc wrapGAppsHook ];
-
-  buildInputs = [ gobject-introspection ];
+  nativeBuildInputs = [ intltool pandoc wrapGAppsHook gobject-introspection ];
 
   propagatedBuildInputs = [
      gtk3
