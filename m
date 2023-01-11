From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdot: fix Gtk error
Date: Wed, 11 Jan 2023 15:53:55 +0000
Message-ID: <210215.patch.12c63ab03c3b@nixpkgs.nixlore.dev>
In-Reply-To: <210215@nixpkgs.nixlore.dev>
References: <210215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210215/commits/12c63ab03c3b552ac00ac487d2710c969b412581
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move gobject-introspection to nativeBuildInputs to fix the fallowing
runtime error:

ValueError: Namespace Gtk not available
---
 pkgs/development/python-modules/xdot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xdot/default.nix b/pkgs/development/python-modules/xdot/default.nix
index a07235006c9a..ef413e79c2a8 100644
--- a/pkgs/development/python-modules/xdot/default.nix
+++ b/pkgs/development/python-modules/xdot/default.nix
@@ -11,8 +11,8 @@ buildPythonPackage rec {
   };
 
   disabled = !isPy3k;
-  nativeBuildInputs = [ wrapGAppsHook ];
-  propagatedBuildInputs = [ gobject-introspection pygobject3 graphviz gtk3 numpy ];
+  nativeBuildInputs = [ gobject-introspection wrapGAppsHook ];
+  propagatedBuildInputs = [ pygobject3 graphviz gtk3 numpy ];
   checkInputs = [ xvfb-run ];
 
   postInstall = ''
