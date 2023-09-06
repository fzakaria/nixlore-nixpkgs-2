From: "toaru yousei" <52622517+toyo-chi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trackma: switch to pydbus for MPRIS tracker
Date: Wed, 06 Sep 2023 16:43:00 +0000
Message-ID: <253658.patch.002576914316@nixpkgs.nixlore.dev>
In-Reply-To: <253658@nixpkgs.nixlore.dev>
References: <253658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253658/commits/00257691431600d22ddb95a19bc0cf1d13fc7bef
X-GitHub-Login: toyo-chi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trackma uses pydbus since v0.8.5:
https://github.com/z411/trackma/releases/tag/v0.8.5
https://github.com/z411/trackma/pull/529

(cherry picked from commit ca34abab702c7f95e1fdbca1338cc691d6edf340)
---
 pkgs/tools/misc/trackma/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/trackma/default.nix b/pkgs/tools/misc/trackma/default.nix
index 855585dde3f8..c7ec303e86f0 100644
--- a/pkgs/tools/misc/trackma/default.nix
+++ b/pkgs/tools/misc/trackma/default.nix
@@ -42,9 +42,9 @@ python3.pkgs.buildPythonApplication rec {
 
   propagatedBuildInputs = with python3.pkgs; ([ urllib3 ]
     ++ lib.optionals withQT [ pyqt5 ]
-    ++ lib.optionals withGTK [ pycairo ]
+    ++ lib.optionals withGTK [ pycairo pygobject3 ]
     ++ lib.optionals withCurses [ urwid ]
-    ++ lib.optionals stdenv.isLinux [ dbus-python pygobject3 pyinotify ]
+    ++ lib.optionals stdenv.isLinux [ pydbus pyinotify ]
     ++ lib.optionals (withGTK || withQT) [ pillow ]);
 
   dontWrapQtApps = true;
