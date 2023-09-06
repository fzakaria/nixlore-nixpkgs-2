From: "CnTeng" <me@snakepi.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.nvim-bqf: add plugin dependencies
Date: Wed, 06 Sep 2023 06:02:41 +0000
Message-ID: <253581.patch.eca097beb86e@nixpkgs.nixlore.dev>
In-Reply-To: <253581@nixpkgs.nixlore.dev>
References: <253581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253581/commits/eca097beb86eb6f30b9968cb6d4c4e0f9ef34ca2
X-GitHub-Login: CnTeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vimPlugins.nvim-bqf: add plugin dependencies
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 7ef054e057fe..84b92b406935 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -834,6 +834,10 @@ self: super: {
     dependencies = with self; [ plenary-nvim ];
   };
 
+  nvim-bqf = super.nvim-bqf.overrideAttrs {
+    dependencies = with self; [ fzfWrapper ];
+  };
+
   nvim-coverage = super.nvim-coverage.overrideAttrs {
     dependencies = with self; [ plenary-nvim ];
   };
