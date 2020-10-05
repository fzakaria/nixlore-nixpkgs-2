From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/installer: drop the extra nixUnstable in nixos-install
Date: Mon, 05 Oct 2020 09:50:26 +0000
Message-ID: <99615.patch.544059b01f30@nixpkgs.nixlore.dev>
In-Reply-To: <99615@nixpkgs.nixlore.dev>
References: <99615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99615/commits/544059b01f30d7d00939b27b82bb5bd4a974d45a
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only nix version available in the installer should be the version
configure in the module system. If someone needs `nixUnstable` in their
`nixos-install` they should probably set the module option and not just
add it to the closure.
---
 nixos/modules/installer/tools/tools.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index e1e1b47aafcb..666a1eff0e62 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -23,7 +23,6 @@ let
     inherit (pkgs) runtimeShell;
     nix = config.nix.package.out;
     path = makeBinPath [
-      pkgs.nixUnstable
       pkgs.jq
       nixos-enter
     ];
