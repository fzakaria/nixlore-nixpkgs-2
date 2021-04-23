From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbsd.librpcsvc: fix build
Date: Fri, 23 Apr 2021 15:01:59 +0000
Message-ID: <120348.patch.152179f71dc1@nixpkgs.nixlore.dev>
In-Reply-To: <120348@nixpkgs.nixlore.dev>
References: <120348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120348/commits/152179f71dc14ae999a1ff52c9ee9f8232e60c72
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested by building pkgsCross.x86_64-netbsd.netbsd.librpcsvc on
x86_64-linux.
---
 pkgs/os-specific/bsd/netbsd/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
index 5492ba9087ed..3b303eb50649 100644
--- a/pkgs/os-specific/bsd/netbsd/default.nix
+++ b/pkgs/os-specific/bsd/netbsd/default.nix
@@ -658,6 +658,11 @@ in lib.makeScopeWithSplicing
     sha256 = "14ri9w6gdhsm4id5ck133syyvbmkbknfa8w0xkklm726nskhfkj7";
     makeFlags = [ "INCSDIR=$(out)/include/rpcsvc" ];
     meta.platforms = lib.platforms.netbsd;
+    nativeBuildInputs = with buildPackages.netbsd; [
+      bsdSetupHook
+      makeMinimal
+      install tsort lorder rpcgen statHook
+    ];
   };
 
   librt = mkDerivation {
