From: "Krzysztof Kotlenga" <k.kotlenga@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.jellybeans-nvim: Add a missing lush dependency
Date: Fri, 27 Jan 2023 11:45:50 +0000
Message-ID: <212943.patch.1f911bc3fc3e@nixpkgs.nixlore.dev>
In-Reply-To: <212943@nixpkgs.nixlore.dev>
References: <212943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212943/commits/1f911bc3fc3ed501eb37645fea125b23af8c4b94
X-GitHub-Login: pocek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index d02431e8bfdf..3086cbf82414 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -506,6 +506,10 @@ self: super: {
     };
   });
 
+  jellybeans-nvim = super.jellybeans-nvim.overrideAttrs (old: {
+    dependencies = with self; [ lush-nvim ];
+  });
+
   LanguageClient-neovim =
     let
       version = "0.1.161";
