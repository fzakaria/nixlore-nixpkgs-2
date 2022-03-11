From: "Tams Hetesi" <tams@tams.hu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obsidian: Add obsidian:// scheme handler
Date: Fri, 11 Mar 2022 20:43:25 +0000
Message-ID: <163701.patch.77135ce76320@nixpkgs.nixlore.dev>
In-Reply-To: <163701@nixpkgs.nixlore.dev>
References: <163701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163701/commits/77135ce76320db6a32037a3470b939123552e691
X-GitHub-Login: tams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/obsidian/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
index 67a0939ddab9..813ef5a85777 100644
--- a/pkgs/applications/misc/obsidian/default.nix
+++ b/pkgs/applications/misc/obsidian/default.nix
@@ -49,8 +49,9 @@ let
       desktopName = "Obsidian";
       comment = "Knowledge base";
       icon = "obsidian";
-      exec = "obsidian";
+      exec = "obsidian %u";
       categories = [ "Office" ];
+      mimeTypes = [ "x-scheme-handler/obsidian" ];
     };
 
     inherit pname version src;
