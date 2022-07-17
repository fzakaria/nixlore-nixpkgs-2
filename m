From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] hcloud: add fish to shell autocompletion
Date: Sun, 17 Jul 2022 19:25:25 +0000
Message-ID: <181877.patch.7d569cc4f689@nixpkgs.nixlore.dev>
In-Reply-To: <181877@nixpkgs.nixlore.dev>
References: <181877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181877/commits/7d569cc4f68929b3d03136ce710aadca2c16ab32
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c6f4b24770571ad9847ef858fb3384a3b1ecdf10)
---
 pkgs/development/tools/hcloud/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/hcloud/default.nix b/pkgs/development/tools/hcloud/default.nix
index c8d42b24ddf9..1b6489a74c82 100644
--- a/pkgs/development/tools/hcloud/default.nix
+++ b/pkgs/development/tools/hcloud/default.nix
@@ -21,7 +21,7 @@ buildGoModule rec {
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = ''
-    for shell in bash zsh; do
+    for shell in bash fish zsh; do
       $out/bin/hcloud completion $shell > hcloud.$shell
       installShellCompletion hcloud.$shell
     done
