From: "toaru yousei" <52622517+toyo-chi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trackma: 0.8.5 -> 0.8.6
Date: Wed, 06 Sep 2023 16:43:01 +0000
Message-ID: <253658.patch.9be7baca8dc6@nixpkgs.nixlore.dev>
In-Reply-To: <253658@nixpkgs.nixlore.dev>
References: <253658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253658/commits/9be7baca8dc6ee747d9590c925fe3bcc81f8dded
X-GitHub-Login: toyo-chi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to pyproject:
https://aur.archlinux.org/packages/trackma-git#comment-902732
https://github.com/z411/trackma/pull/653

(cherry picked from commit fdd91716e4a1d37e390bd63aade812700fa2db2b)
---
 pkgs/tools/misc/trackma/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/trackma/default.nix b/pkgs/tools/misc/trackma/default.nix
index c7ec303e86f0..51e814d74570 100644
--- a/pkgs/tools/misc/trackma/default.nix
+++ b/pkgs/tools/misc/trackma/default.nix
@@ -24,23 +24,24 @@ let
 in
 python3.pkgs.buildPythonApplication rec {
   pname = "trackma";
-  version = "0.8.5";
+  version = "0.8.6";
+  format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "z411";
     repo = "trackma";
     rev = "v${version}";
-    sha256 = "sha256-BjZw/AYFlTYtgJTDFOALHx1d71ZQsYZ2TXnEUeQVvpw=";
+    sha256 = "qlkFQSJFjxkGd5WkNGfyAo64ys8VJLep/ZOL6icXQ4c=";
     fetchSubmodules = true; # for anime-relations submodule
   };
 
-  nativeBuildInputs = [ copyDesktopItems ]
+  nativeBuildInputs = [ copyDesktopItems python3.pkgs.poetry-core ]
     ++ lib.optionals withGTK [ wrapGAppsHook gobject-introspection ]
     ++ lib.optionals withQT [ qt5.wrapQtAppsHook ];
 
   buildInputs = lib.optionals withGTK [ glib gtk3 ];
 
-  propagatedBuildInputs = with python3.pkgs; ([ urllib3 ]
+  propagatedBuildInputs = with python3.pkgs; ([ requests ]
     ++ lib.optionals withQT [ pyqt5 ]
     ++ lib.optionals withGTK [ pycairo pygobject3 ]
     ++ lib.optionals withCurses [ urwid ]
