From: "Mattia Gheda" <ghedamat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obsidian: add uri scheme support to obsidian.desktop file
Date: Sun, 30 Jan 2022 00:49:23 +0000
Message-ID: <157333.patch.a1a778f3d891@nixpkgs.nixlore.dev>
In-Reply-To: <157333@nixpkgs.nixlore.dev>
References: <157333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157333/commits/a1a778f3d891a62cccd1c1f01bf051524093491a
X-GitHub-Login: ghedamat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(pkg-name | nixos/<module>): (from -> to | init at version | refactor | etc)
---
 pkgs/applications/misc/obsidian/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
index 290553b8d345..a5571e4456fe 100644
--- a/pkgs/applications/misc/obsidian/default.nix
+++ b/pkgs/applications/misc/obsidian/default.nix
@@ -14,8 +14,9 @@ let
     desktopName = "Obsidian";
     comment = "Knowledge base";
     icon = "obsidian";
-    exec = "obsidian";
+    exec = "obsidian %u";
     categories = "Office";
+    mimeType = "text/html;x-scheme-handler/obsidian;";
   };
 
   updateScript = writeScript "obsidian-updater" ''
