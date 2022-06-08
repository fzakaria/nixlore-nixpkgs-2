From: "Evan Stoll" <evanjsx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] polychromatic: use pkgs.meson, not python3Packages.meson
Date: Wed, 08 Jun 2022 17:52:03 +0000
Message-ID: <176932.patch.57700dd3d5e7@nixpkgs.nixlore.dev>
In-Reply-To: <176932@nixpkgs.nixlore.dev>
References: <176932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176932/commits/57700dd3d5e75ab88ab99fb09418254c527ee1ff
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bdc54e32309d..c7f2776647f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24729,7 +24729,9 @@ with pkgs;
 
   poly = callPackage ../data/fonts/poly { };
 
-  polychromatic = python3Packages.callPackage ../applications/misc/polychromatic { };
+  polychromatic = python3Packages.callPackage ../applications/misc/polychromatic {
+    meson = pkgs.meson;
+  };
 
   polytopes_db = callPackage ../data/misc/polytopes_db { };
 
