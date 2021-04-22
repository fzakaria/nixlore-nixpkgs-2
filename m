From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbsd.i18n_module: fix build
Date: Thu, 22 Apr 2021 16:46:50 +0000
Message-ID: <120241.patch.48d919d58179@nixpkgs.nixlore.dev>
In-Reply-To: <120241@nixpkgs.nixlore.dev>
References: <120241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120241/commits/48d919d5817982605f77139a942f4e382b98d5b8
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested building pkgsCross.x86_64-netbsd.netbsd.i18n_module from
x86_64-linux.
---
 pkgs/os-specific/bsd/netbsd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
index 978f163bfafe..ff7a0e6ff8c3 100644
--- a/pkgs/os-specific/bsd/netbsd/default.nix
+++ b/pkgs/os-specific/bsd/netbsd/default.nix
@@ -620,6 +620,7 @@ let
     version = "8.0";
     sha256 = "0w6y5v3binm7gf2kn7y9jja8k18rhnyl55cvvfnfipjqdxvxd9jd";
     meta.platforms = lib.platforms.netbsd;
+    extraPaths = [ libc.src ];
   };
 
   csu = mkDerivation {
