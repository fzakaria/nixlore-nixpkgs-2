From: "Sebastian Krohn" <sebastian.krohn@exoscale.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] exoscale-cli: 1.12.0 -> 1.14.0
Date: Wed, 08 Jul 2020 11:19:05 +0000
Message-ID: <92705.patch.b116cee2320b@nixpkgs.nixlore.dev>
In-Reply-To: <92705@nixpkgs.nixlore.dev>
References: <92705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92705/commits/b116cee2320bec96f9a1850076b32974bb1bc67e
X-GitHub-Login: dramaturg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/exoscale-cli/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/exoscale-cli/default.nix b/pkgs/tools/admin/exoscale-cli/default.nix
index d7830f08d7e0..c3c51a560525 100644
--- a/pkgs/tools/admin/exoscale-cli/default.nix
+++ b/pkgs/tools/admin/exoscale-cli/default.nix
@@ -2,16 +2,17 @@
 
 buildGo114Package rec {
   pname = "exoscale-cli";
-  version = "1.12.0";
+  version = "1.14.0";
 
   src = fetchFromGitHub {
     owner  = "exoscale";
     repo   = "cli";
     rev    = "v${version}";
-    sha256 = "04ym7mfv565icj3lmd2nrvq9asawwmmzg09681pj9py61ws56bxr";
+    sha256 = "10sx542m6r6yq99nqn69bjfc6rv4nr9swi74rfccxb7dbifdrqpp";
   };
 
   goPackagePath = "github.com/exoscale/cli";
+  buildFlags = "-ldflags=-X=main.version=${version}";
 
   # ensures only the cli binary is built and we don't clutter bin/ with submodules
   subPackages = [ "." ];
