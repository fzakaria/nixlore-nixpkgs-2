From: "Dmitry Shachnev" <mitya57@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] gitea: Fix substitution in wrong file after rebasing a patch
Date: Mon, 22 May 2023 19:54:31 +0000
Message-ID: <233477.patch.2a294648ca23@nixpkgs.nixlore.dev>
In-Reply-To: <233477@nixpkgs.nixlore.dev>
References: <233477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233477/commits/2a294648ca23ee0f8b5d7692114fc9c99468eefa
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This command is needed to substitute @data@ which is added by
static-root-path.patch. When this patch was rebased for 1.19.0,
the file name changed, but the command was not updated.
---
 pkgs/applications/version-management/gitea/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/gitea/default.nix b/pkgs/applications/version-management/gitea/default.nix
index fabf0907b369..1d29534a976e 100644
--- a/pkgs/applications/version-management/gitea/default.nix
+++ b/pkgs/applications/version-management/gitea/default.nix
@@ -34,7 +34,7 @@ buildGoModule rec {
   ];
 
   postPatch = ''
-    substituteInPlace modules/setting/setting.go --subst-var data
+    substituteInPlace modules/setting/server.go --subst-var data
   '';
 
   subPackages = [ "." ];
