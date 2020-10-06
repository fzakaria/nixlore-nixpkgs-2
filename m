From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/installer: drop the extra nixUnstable in nixos-install
Date: Tue, 06 Oct 2020 20:32:59 +0000
Message-ID: <99897.patch.0f6fffa4d062@nixpkgs.nixlore.dev>
In-Reply-To: <99897@nixpkgs.nixlore.dev>
References: <99897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99897/commits/0f6fffa4d062c6f7f96092a73076b576c5625c88
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only nix version available in the installer should be the version
configure in the module system. If someone needs `nixUnstable` in their
`nixos-install` they should probably set the module option and not just
add it to the closure.

(cherry picked from commit 544059b01f30d7d00939b27b82bb5bd4a974d45a)
---
 nixos/modules/installer/tools/tools.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 1da3a5b27eb1..666a1eff0e62 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -22,10 +22,9 @@ let
     src = ./nixos-install.sh;
     inherit (pkgs) runtimeShell;
     nix = config.nix.package.out;
-    path = makeBinPath [ 
-      pkgs.nixUnstable 
+    path = makeBinPath [
       pkgs.jq
-      nixos-enter 
+      nixos-enter
     ];
   };
 
