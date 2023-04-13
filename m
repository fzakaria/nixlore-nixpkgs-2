From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] qt6.qttools: symlink bin to dev output
Date: Thu, 13 Apr 2023 13:25:06 +0000
Message-ID: <226018.patch.0bad2288a751@nixpkgs.nixlore.dev>
In-Reply-To: <226018@nixpkgs.nixlore.dev>
References: <226018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226018/commits/0bad2288a751fc4023da1cf70902a2847100616d
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are several reference to "${qttools.dev}/bin" treewide, adding the
symlink to fix compatibility with these packages.
---
 pkgs/development/libraries/qt-6/modules/qttools.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qttools.nix b/pkgs/development/libraries/qt-6/modules/qttools.nix
index bce5841521f9..441e080653b8 100644
--- a/pkgs/development/libraries/qt-6/modules/qttools.nix
+++ b/pkgs/development/libraries/qt-6/modules/qttools.nix
@@ -41,4 +41,8 @@ qtModule {
     "bin/macdeployqt"
   ];
 
+  postInstall = ''
+    mkdir -p "$dev"
+    ln -s "$out/bin" "$dev/bin"
+  '';
 }
