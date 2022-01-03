From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/42] spacenav-cube-example: make build src name independent
Date: Mon, 03 Jan 2022 20:16:51 +0000
Message-ID: <153386.patch.68e058fa8f59@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386/commits/68e058fa8f595fe1307bc712d355fd2963c0d386
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/spacenav-cube-example/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/spacenav-cube-example/default.nix b/pkgs/applications/misc/spacenav-cube-example/default.nix
index e361ceb5b638..a45edd281005 100644
--- a/pkgs/applications/misc/spacenav-cube-example/default.nix
+++ b/pkgs/applications/misc/spacenav-cube-example/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation {
 
   src = libspnav.src;
 
-  sourceRoot = "${src.name}/examples/cube";
+  prePatch = "cd examples/cube";
 
   buildInputs = [ libX11 mesa_glu libspnav ];
 
