From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/misc/gramps/default.nix
Date: Wed, 23 Aug 2023 10:43:39 +0000
Message-ID: <250953.patch.68a106ac1949@nixpkgs.nixlore.dev>
In-Reply-To: <250953@nixpkgs.nixlore.dev>
References: <250953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250953/commits/68a106ac19498c7ad5c340f3d168043dd7c6cae5
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/applications/misc/gramps/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/gramps/default.nix b/pkgs/applications/misc/gramps/default.nix
index 0811fce21758b..9d11b7e46e00c 100644
--- a/pkgs/applications/misc/gramps/default.nix
+++ b/pkgs/applications/misc/gramps/default.nix
@@ -34,13 +34,15 @@ buildPythonApplication rec {
     gettext
     gobject-introspection
     pythonPackages.setuptools
+  ];
+
+  nativeCheckInputs = [
+    glibcLocales
     pythonPackages.jsonschema
     pythonPackages.mock
     pythonPackages.lxml
   ];
 
-  nativeCheckInputs = [ glibcLocales ];
-
   buildInputs = [ gtk3 pango gexiv2 ]
     # Map support
     ++ lib.optionals enableOSM [ osm-gps-map glib-networking ]
