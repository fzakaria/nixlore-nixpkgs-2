From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbsd.libcrypt: fix build
Date: Fri, 23 Apr 2021 15:22:26 +0000
Message-ID: <120351.patch.e8a81f2f99a9@nixpkgs.nixlore.dev>
In-Reply-To: <120351@nixpkgs.nixlore.dev>
References: <120351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120351/commits/e8a81f2f99a9673f66be848f3200f35a5560e0ae
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested by building pkgsCross.x86_64-netbsd.netbsd.libcrypt on
x86_64-linux.
---
 pkgs/os-specific/bsd/netbsd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
index 13ae4fa37497..f21e0ce1731d 100644
--- a/pkgs/os-specific/bsd/netbsd/default.nix
+++ b/pkgs/os-specific/bsd/netbsd/default.nix
@@ -672,6 +672,7 @@ in lib.makeScopeWithSplicing
     path = "lib/libcrypt";
     version = "8.0";
     sha256 = "0siqan1wdqmmhchh2n8w6a8x1abbff8n4yb6jrqxap3hqn8ay54g";
+    SHLIBINSTALLDIR = "$(out)/lib";
     meta.platforms = lib.platforms.netbsd;
   };
 
