From: =?utf-8?q?Karel_Ko=C4=8D=C3=AD?= <cynerd@email.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pygobject3: fix build when cross-compiling
Date: Sat, 02 Jul 2022 11:00:32 +0000
Message-ID: <179891.patch.1c5bf2908ff1@nixpkgs.nixlore.dev>
In-Reply-To: <179891@nixpkgs.nixlore.dev>
References: <179891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179891/commits/1c5bf2908ff1828b6787e00381bffacd607fec66
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This disables tests builds when cross-compiling. Tests are not executed
but when cross-compiling they are build in default. The build in such
case fails.
---
 pkgs/development/python-modules/pygobject/3.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pygobject/3.nix b/pkgs/development/python-modules/pygobject/3.nix
index 447d49a9442e..f72ee0c894c9 100644
--- a/pkgs/development/python-modules/pygobject/3.nix
+++ b/pkgs/development/python-modules/pygobject/3.nix
@@ -48,6 +48,10 @@ buildPythonPackage rec {
     cairo
   ];
 
+  mesonFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    "-Dtests=false"
+  ];
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = pname;
