From: "Tobias Happ" <tobias.happ@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] supabase-cli: add updateScript
Date: Wed, 21 Dec 2022 22:13:14 +0000
Message-ID: <207156.patch.0226ed488666@nixpkgs.nixlore.dev>
In-Reply-To: <207156@nixpkgs.nixlore.dev>
References: <207156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207156/commits/0226ed488666bfbc23a0feb354aeb2315f254d46
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/supabase-cli/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/supabase-cli/default.nix b/pkgs/development/tools/supabase-cli/default.nix
index 39ec1d018d37..f573ef0b82f8 100644
--- a/pkgs/development/tools/supabase-cli/default.nix
+++ b/pkgs/development/tools/supabase-cli/default.nix
@@ -2,6 +2,7 @@
 , buildGoModule
 , fetchFromGitHub
 , installShellFiles
+, nix-update-script
 }:
 
 buildGoModule rec {
@@ -33,6 +34,10 @@ buildGoModule rec {
       --zsh <($out/bin/supabase completion zsh)
   '';
 
+  passthru.updateScript = nix-update-script {
+    attrPath = "supabase-cli";
+  };
+
   meta = with lib; {
     description = "A CLI for interacting with supabase";
     homepage = "https://github.com/supabase/cli";
