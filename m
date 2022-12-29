From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] OVMF: add suffix for i686
Date: Thu, 29 Dec 2022 20:47:06 +0000
Message-ID: <208277.patch.9b0415174eaa@nixpkgs.nixlore.dev>
In-Reply-To: <208277@nixpkgs.nixlore.dev>
References: <208277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208277/commits/9b0415174eaa91d5ab5cafee8f43b7d490e6e487
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes eval of the ZFS NixOS tests on i686.

Fixes: 22b6f785a7a ("nixos/tests/zfs: Represent real world usage better")
---
 pkgs/applications/virtualization/OVMF/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
index 1e2e8c764a9e..201d11e59742 100644
--- a/pkgs/applications/virtualization/OVMF/default.nix
+++ b/pkgs/applications/virtualization/OVMF/default.nix
@@ -21,6 +21,7 @@ let
   version = lib.getVersion edk2;
 
   suffixes = {
+    i686 = "FV/OVMF";
     x86_64 = "FV/OVMF";
     aarch64 = "FV/AAVMF";
   };
