From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbsd.libpthread: fix build
Date: Fri, 23 Apr 2021 15:18:01 +0000
Message-ID: <120350.patch.870ce0999b1b@nixpkgs.nixlore.dev>
In-Reply-To: <120350@nixpkgs.nixlore.dev>
References: <120350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120350/commits/870ce0999b1bce14c38b6c220c53811a5ccf447d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested by building pkgsCross.x86_64-netbsd.netbsd.libpthread on
x86_64-linux.
---
 pkgs/os-specific/bsd/netbsd/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
index 13ae4fa37497..59badf75f36f 100644
--- a/pkgs/os-specific/bsd/netbsd/default.nix
+++ b/pkgs/os-specific/bsd/netbsd/default.nix
@@ -691,6 +691,8 @@ in lib.makeScopeWithSplicing
     installPhase = null;
     noCC = false;
     dontBuild = false;
+    buildInputs = with self; [ headers ];
+    extraPaths = with self; [ common.src libc.src sys.src ];
   };
 
   libresolv = mkDerivation {
