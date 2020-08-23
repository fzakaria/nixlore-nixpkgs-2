From: "Jamie McClymont" <jamie@kwiius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] caddy2: pin to go 1.14
Date: Sun, 23 Aug 2020 07:39:28 +0000
Message-ID: <96065.patch.7a3a98776a65@nixpkgs.nixlore.dev>
In-Reply-To: <96065@nixpkgs.nixlore.dev>
References: <96065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96065/commits/7a3a98776a65e0e2c5de2751950b86f5b8015265
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 09457695099e..dbba24d324cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1486,10 +1486,12 @@ in
     '';
   });
 
-  caddy2 = callPackage ../servers/caddy/v2.nix { };
   caddy = callPackage ../servers/caddy {
     buildGoModule = buildGo114Module;
   };
+  caddy2 = callPackage ../servers/caddy/v2.nix {
+    buildGoModule = buildGo114Module;
+  };
   traefik = callPackage ../servers/traefik { };
 
   calamares = libsForQt5.callPackage ../tools/misc/calamares {
