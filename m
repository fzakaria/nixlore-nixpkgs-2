From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/25] [DONTMERGE] pyqtwebengine: kludge: add -I flags manually
Date: Fri, 05 May 2023 19:10:38 +0000
Message-ID: <230171.patch.a7f9220f14a5@nixpkgs.nixlore.dev>
In-Reply-To: <230171@nixpkgs.nixlore.dev>
References: <230171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230171/commits/a7f9220f14a51bf5eead6974af94b495a87270d6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqtwebengine/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pyqtwebengine/default.nix b/pkgs/development/python-modules/pyqtwebengine/default.nix
index 81ab5fd2cba9..3e37014bad02 100644
--- a/pkgs/development/python-modules/pyqtwebengine/default.nix
+++ b/pkgs/development/python-modules/pyqtwebengine/default.nix
@@ -48,6 +48,9 @@ in buildPythonPackage rec {
     qtwebchannel
   ];
 
+  # TODO: figure out why the env hooks aren't adding these inclusions automatically
+  env.NIX_CFLAGS_COMPILE = "-I${lib.getDev qtbase}/include/QtPrintSupport/ -I${lib.getDev qtwebchannel}/include/QtWebChannel/";
+
   propagatedBuildInputs = [ pyqt5 ];
 
   dontWrapQtApps = true;
