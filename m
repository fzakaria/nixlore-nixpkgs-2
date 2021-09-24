From: "Mark Sagi-Kazar" <mark.sagikazar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotestsum: fix package name in ldflags
Date: Fri, 24 Sep 2021 23:56:13 +0000
Message-ID: <139366.patch.b7d6c64871a6@nixpkgs.nixlore.dev>
In-Reply-To: <139366@nixpkgs.nixlore.dev>
References: <139366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139366/commits/b7d6c64871a68f76979015b7434233d84370686e
X-GitHub-Login: sagikazarmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Mark Sagi-Kazar <mark.sagikazar@gmail.com>
---
 pkgs/development/tools/gotestsum/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/gotestsum/default.nix b/pkgs/development/tools/gotestsum/default.nix
index 161aba5d68f6..5ab7497c9a22 100644
--- a/pkgs/development/tools/gotestsum/default.nix
+++ b/pkgs/development/tools/gotestsum/default.nix
@@ -15,7 +15,7 @@ buildGoModule rec {
 
   doCheck = false;
 
-  ldflags = [ "-s" "-w" "-X main.version=${version}" ];
+  ldflags = [ "-s" "-w" "-X gotest.tools/gotestsum/cmd.version=${version}" ];
 
   subPackages = [ "." ];
 
