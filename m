From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tortoisehg: Add qt5.qtwayland support
Date: Wed, 20 Sep 2023 16:20:46 +0000
Message-ID: <256326.patch.2b7716202018@nixpkgs.nixlore.dev>
In-Reply-To: <256326@nixpkgs.nixlore.dev>
References: <256326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256326/commits/2b7716202018b2840a0730030c87c3112d0de053
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/tortoisehg/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/version-management/tortoisehg/default.nix b/pkgs/applications/version-management/tortoisehg/default.nix
index 9c27c9a4bffc..7e830e1077a5 100644
--- a/pkgs/applications/version-management/tortoisehg/default.nix
+++ b/pkgs/applications/version-management/tortoisehg/default.nix
@@ -23,6 +23,10 @@ python3Packages.buildPythonApplication rec {
     qscintilla-qt5
     iniparse
   ];
+  buildInputs = [
+    # Makes wrapQtAppsHook add these qt libraries to the wrapper search paths
+    qt5.qtwayland
+  ];
 
   # In order to spare double wrapping, we use:
   preFixup = ''
