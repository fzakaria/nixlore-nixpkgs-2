From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovimUtils: put customRC before plugins
Date: Thu, 27 May 2021 08:33:25 +0000
Message-ID: <124577.patch.3d86663760cc@nixpkgs.nixlore.dev>
In-Reply-To: <124577@nixpkgs.nixlore.dev>
References: <124577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124577/commits/3d86663760ccb0d416767eb3a78fa40b0f0be8d3
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This matches the behaviour of home-manager better
---
 pkgs/applications/editors/neovim/utils.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
index a7d8f00c664f..98f1f4a5a839 100644
--- a/pkgs/applications/editors/neovim/utils.nix
+++ b/pkgs/applications/editors/neovim/utils.nix
@@ -62,7 +62,7 @@ let
             (map (x: if x.optional == true then x.plugin else null)
               pluginsNormalized);
         };
-        customRC = pluginRc + customRC;
+        customRC = customRC + pluginRc;
       };
 
       # A function to get the configuration string (if any) from an element of 'plugins'
