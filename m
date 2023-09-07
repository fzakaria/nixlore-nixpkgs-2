From: "Ivan Kovnatsky" <75213+ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.@commitlint/config-conventional: add as package
Date: Thu, 07 Sep 2023 08:52:30 +0000
Message-ID: <253821.patch.0b4daf49e229@nixpkgs.nixlore.dev>
In-Reply-To: <253821@nixpkgs.nixlore.dev>
References: <253821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253821/commits/0b4daf49e229dac255a9a46e52d3dad7dbe303f7
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a big expert in node packaging, any improvements, advices are
welcome. I thought about adding it as a dep to @commitlint/cli, but as
it's being generated not sure the dep could be specified there.

Close https://github.com/NixOS/nixpkgs/issues/250767.
---
 pkgs/development/node-packages/main-programs.nix | 1 +
 pkgs/top-level/all-packages.nix                  | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/pkgs/development/node-packages/main-programs.nix b/pkgs/development/node-packages/main-programs.nix
index ed253a211345..00ebf03d1698 100644
--- a/pkgs/development/node-packages/main-programs.nix
+++ b/pkgs/development/node-packages/main-programs.nix
@@ -13,6 +13,7 @@
   "@astrojs/language-server" = "astro-ls";
   "@babel/cli" = "babel";
   "@commitlint/cli" = "commitlint";
+  "@commitlint/config-conventional" = "commitlint-config-conventional";
   "@forge/cli" = "forge";
   "@gitbeaker/cli" = "gitbeaker";
   "@mermaid-js/mermaid-cli" = "mmdc";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 29c842221f81..991a4c27dc0e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2156,6 +2156,8 @@ with pkgs;
 
   commitlint = nodePackages."@commitlint/cli";
 
+  commitlint-config-conventional = nodePackages."@commitlint/config-conventional";
+
   conform = callPackage ../applications/version-management/conform { };
 
   datalad = callPackage ../applications/version-management/datalad { };
