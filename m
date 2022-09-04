From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muse: don't use $NIX_BUILD_TOP
Date: Sun, 04 Sep 2022 06:42:23 +0000
Message-ID: <189690.patch.d6c61a34bf9c@nixpkgs.nixlore.dev>
In-Reply-To: <189690@nixpkgs.nixlore.dev>
References: <189690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189690/commits/d6c61a34bf9c0ae17671f3080d5005e588c28c8f
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was added in d5b27c6c749d533d5d8699e57a50803d29ad6f68
("muse: fix parallel building"), but was never needed. Removing because
liberal use of $NIX_BUILD_TOP can break `nix-shell` and `keepBuildTree`
(https://github.com/NixOS/nixpkgs/issues/138554).
---
 pkgs/applications/audio/muse/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/audio/muse/default.nix b/pkgs/applications/audio/muse/default.nix
index f5a6bafe792c..89ccf00c6d38 100644
--- a/pkgs/applications/audio/muse/default.nix
+++ b/pkgs/applications/audio/muse/default.nix
@@ -16,10 +16,6 @@ stdenv.mkDerivation rec {
 
   sourceRoot = "source/muse3";
 
-  prePatch = ''
-    chmod u+w $NIX_BUILD_TOP
-  '';
-
   patches = [ ./fix-parallel-building.patch ];
 
   nativeBuildInputs = [ cmake pkg-config qttools wrapQtAppsHook ];
