From: "Keegan Carruthers-Smith" <keegan.csmith@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qutebrowser: use pyqt6-webengine
Date: Sun, 20 Aug 2023 19:42:30 +0000
Message-ID: <250406.patch.c9cc3a2e3eb4@nixpkgs.nixlore.dev>
In-Reply-To: <250406@nixpkgs.nixlore.dev>
References: <250406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250406/commits/c9cc3a2e3eb4661b49176e0c62afd097793c9626
X-GitHub-Login: keegancsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyqtwebengine uses qt5, but since qutebrowser 3.0.0 the derivation is
only building for qt6.

This is part of a goal to have no dependencies of qutebrowser marked as
broken.
---
 pkgs/applications/networking/browsers/qutebrowser/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
index 84d4e69628fc..1f898ed87986 100644
--- a/pkgs/applications/networking/browsers/qutebrowser/default.nix
+++ b/pkgs/applications/networking/browsers/qutebrowser/default.nix
@@ -60,7 +60,7 @@ python3.pkgs.buildPythonApplication {
   ];
 
   propagatedBuildInputs = with python3.pkgs; ([
-    pyyaml pyqtwebengine jinja2 pygments
+    pyyaml pyqt6-webengine jinja2 pygments
     # scripts and userscripts libs
     tldextract beautifulsoup4
     readability-lxml pykeepass stem
