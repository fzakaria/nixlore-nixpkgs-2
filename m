From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rdc: fix build
Date: Thu, 13 Apr 2023 17:44:51 +0000
Message-ID: <226051.patch.ae9946549c09@nixpkgs.nixlore.dev>
In-Reply-To: <226051@nixpkgs.nixlore.dev>
References: <226051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226051/commits/ae9946549c0931e53b4e16518a24c9e857b842ea
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changepage is no longer pulled in by scheme-small, so it must be added explicitly
---
 pkgs/development/tools/misc/rdc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/misc/rdc/default.nix b/pkgs/development/tools/misc/rdc/default.nix
index f26dca64f5bb..110b38de75f8 100644
--- a/pkgs/development/tools/misc/rdc/default.nix
+++ b/pkgs/development/tools/misc/rdc/default.nix
@@ -20,6 +20,7 @@
 let
   latex = lib.optionalAttrs buildDocs texlive.combine {
     inherit (texlive) scheme-small
+    changepage
     latexmk
     varwidth
     multirow
