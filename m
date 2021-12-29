From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] inherd-quake: fix pname, set meta.mainProgram
Date: Wed, 29 Dec 2021 00:44:14 +0000
Message-ID: <152530.patch.487f0c6dbe38@nixpkgs.nixlore.dev>
In-Reply-To: <152530@nixpkgs.nixlore.dev>
References: <152530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152530/commits/487f0c6dbe38942cd44f54e0c2b6878f7dc675bf
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/inherd-quake/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/inherd-quake/default.nix b/pkgs/applications/misc/inherd-quake/default.nix
index 2a8d04daa0c3..c45eec3bb0b8 100644
--- a/pkgs/applications/misc/inherd-quake/default.nix
+++ b/pkgs/applications/misc/inherd-quake/default.nix
@@ -9,12 +9,12 @@
 }:
 
 rustPlatform.buildRustPackage rec {
-  pname = "quake";
+  pname = "inherd-quake";
   version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "phodal";
-    repo = pname;
+    repo = "quake";
     rev = "v${version}";
     sha256 = "1f7k68g18g3dpnrsmhgmz753bly1i3f4lmsljiyp9ap0c6w8ahgg";
   };
@@ -35,5 +35,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/phodal/quake";
     license = licenses.mit;
     maintainers = [ maintainers.elliot ];
+    mainProgram = "quake";
   };
 }
