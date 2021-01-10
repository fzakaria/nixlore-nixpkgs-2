From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tests/zfs: test stable with stable linuxPackages
Date: Sun, 10 Jan 2021 13:12:03 +0000
Message-ID: <108944.patch.68ff9ff31b76@nixpkgs.nixlore.dev>
In-Reply-To: <108944@nixpkgs.nixlore.dev>
References: <108944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108944/commits/68ff9ff31b763533eceffc5af9eb74bb5cd0a2cc
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only unstable is supposed to be compatible with linuxPackages_latest

(cherry picked from commit 61c0e8e6570e32bb3fd6259359b39b4c9e7045b8)
---
 nixos/tests/zfs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
index 87e6c900c98e..756f70c7f7f2 100644
--- a/nixos/tests/zfs.nix
+++ b/nixos/tests/zfs.nix
@@ -8,7 +8,7 @@ with import ../lib/testing-python.nix { inherit system pkgs; };
 let
 
   makeZfsTest = name:
-    { kernelPackage ? pkgs.linuxPackages_latest
+    { kernelPackage ? if enableUnstable then pkgs.linuxPackages_latest else pkgs.linuxPackages
     , enableUnstable ? false
     , extraTest ? ""
     }:
