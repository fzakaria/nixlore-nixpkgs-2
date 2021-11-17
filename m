From: "Bryan A. S" <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] etcd: fix ref in module
Date: Wed, 17 Nov 2021 01:06:40 +0000
Message-ID: <146331.patch.ed77d4e233bd@nixpkgs.nixlore.dev>
In-Reply-To: <146331@nixpkgs.nixlore.dev>
References: <146331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146331/commits/ed77d4e233bd8daf245b4d0f1800c4822166bc92
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/etcd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/etcd.nix b/nixos/modules/services/misc/etcd.nix
index 6e165328bfb8..2658a31350fd 100644
--- a/nixos/modules/services/misc/etcd.nix
+++ b/nixos/modules/services/misc/etcd.nix
@@ -17,8 +17,8 @@ in {
 
     package = mkOption {
       description = "Which etcd derivation to use.";
-      default = pkgs.etcd;
       type = types.package;
+      example = literalExpression "pkgs.etcd_3_5";
     };
 
     name = mkOption {
