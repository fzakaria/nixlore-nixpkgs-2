From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] eksctl: add ldflags
Date: Fri, 03 Jul 2020 05:35:52 +0000
Message-ID: <92133.patch.66db08228225@nixpkgs.nixlore.dev>
In-Reply-To: <92133@nixpkgs.nixlore.dev>
References: <92133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92133/commits/66db082282255f83e5c36cfadd362841a76f8c9f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/eksctl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/admin/eksctl/default.nix b/pkgs/tools/admin/eksctl/default.nix
index cd343f7fa111..ab309a11a6e2 100644
--- a/pkgs/tools/admin/eksctl/default.nix
+++ b/pkgs/tools/admin/eksctl/default.nix
@@ -17,6 +17,8 @@ buildGoModule rec {
 
   buildFlags = [ "-tags netgo" "-tags release" ];
 
+  buildFlagsArray = [ "-ldflags=-s -w -X github.com/weaveworks/eksctl/pkg/version.gitCommit=${src.rev} -X github.com/weaveworks/eksctl/pkg/version.buildDate=19700101-00:00:00" ];
+
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = ''
