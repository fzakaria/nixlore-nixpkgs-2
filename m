From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] factorio: fix eval
Date: Sun, 14 May 2023 11:47:03 +0000
Message-ID: <231832.patch.893c52156595@nixpkgs.nixlore.dev>
In-Reply-To: <231832@nixpkgs.nixlore.dev>
References: <231832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231832/commits/893c521565957bdf54962d542b77cadace030b07
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
index 97df1c6c249b..7851cd6e8d1e 100644
--- a/pkgs/games/factorio/default.nix
+++ b/pkgs/games/factorio/default.nix
@@ -19,13 +19,13 @@
 , stdenv
 , wayland
 
-, mods ? [ ]
 , mods-dat ? null
 , versionsJson ? ./versions.json
 , username ? ""
 , token ? "" # get/reset token at https://factorio.com/profile
 , experimental ? false # true means to always use the latest branch
-}:
+, ...
+} @ args:
 
 assert releaseType == "alpha"
   || releaseType == "headless"
@@ -35,6 +35,8 @@ let
 
   inherit (lib) importJSON;
 
+  mods = args.mods or [ ];
+
   helpMsg = ''
 
     ===FETCH FAILED===
