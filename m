From: "lordie" <levimanga@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] update supabase-cli to 1.48.1
Date: Thu, 06 Apr 2023 04:06:34 +0000
Message-ID: <224941.patch.73a8defe1f8d@nixpkgs.nixlore.dev>
In-Reply-To: <224941@nixpkgs.nixlore.dev>
References: <224941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224941/commits/73a8defe1f8deee8b279c9cc3c79eef6ea54a30f
X-GitHub-Login: chaoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/supabase-cli/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/supabase-cli/default.nix b/pkgs/development/tools/supabase-cli/default.nix
index 800d610a6d77..c99814b11036 100644
--- a/pkgs/development/tools/supabase-cli/default.nix
+++ b/pkgs/development/tools/supabase-cli/default.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "supabase-cli";
-  version = "1.29.3";
+  version = "1.48.1";
 
   src = fetchFromGitHub {
     owner = "supabase";
     repo = "cli";
     rev = "v${version}";
-    sha256 = "sha256-VA2OU2lnrbqNrQgyxYz2fh+jrJkHWTIOVrdYBwaK2kI=";
+    sha256 = "sha256-BTUeGaWWkq1kMGInpu/zlJ7lFSSoiPlTDS/jjKe/uD4=";
   };
 
-  vendorSha256 = "sha256-pzbwHnUCZkHmj+ZKJJ3zGG1pVHYlvoMMF3jx9FYg01U=";
+  vendorSha256 = "sha256-P0smUEw6nI2KTrvPCn2Dxm3mrM6f/O4i8P6P0UuDXzo=";
 
   ldflags = [ "-s" "-w" "-X" "github.com/supabase/cli/cmd.version=${version}" ];
 
@@ -25,7 +25,7 @@ buildGoModule rec {
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = ''
-    rm $out/bin/{codegen,docgen,listdep}
+    rm $out/bin/{codegen,docs,listdep}
     mv $out/bin/{cli,supabase}
 
     installShellCompletion --cmd supabase \
