From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbsd.libresolv: fix build
Date: Thu, 22 Apr 2021 16:38:18 +0000
Message-ID: <120239.patch.ca7f261a60c2@nixpkgs.nixlore.dev>
In-Reply-To: <120239@nixpkgs.nixlore.dev>
References: <120239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120239/commits/ca7f261a60c2da8f2692df75e002b56928c2da60
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested building pkgsCross.x86_64-netbsd.netbsd.libresolv from
x86_64-linux.
---
 pkgs/os-specific/bsd/netbsd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
index 978f163bfafe..4325f70f8d22 100644
--- a/pkgs/os-specific/bsd/netbsd/default.nix
+++ b/pkgs/os-specific/bsd/netbsd/default.nix
@@ -606,6 +606,7 @@ let
     version = "8.0";
     sha256 = "11vpb3p2343wyrhw4v9gwz7i0lcpb9ysmfs9gsx56b5gkgipdy4v";
     meta.platforms = lib.platforms.netbsd;
+    extraPaths = [ libc.src ];
   };
 
   libm = mkDerivation {
