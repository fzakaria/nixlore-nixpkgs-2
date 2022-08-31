From: "MatthewCroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update nixos/modules/installer/cd-dvd/channel.nix
Date: Wed, 31 Aug 2022 13:44:20 +0000
Message-ID: <189113.patch.c40da01e17c9@nixpkgs.nixlore.dev>
In-Reply-To: <189113@nixpkgs.nixlore.dev>
References: <189113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189113/commits/c40da01e17c96a769be6c0ed037f6e3eae9edea8
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Louis Bettens <lourkeur@users.noreply.github.com>
---
 nixos/modules/installer/cd-dvd/channel.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/cd-dvd/channel.nix b/nixos/modules/installer/cd-dvd/channel.nix
index 9893f5aa7dcb..2a0feaeb2845 100644
--- a/nixos/modules/installer/cd-dvd/channel.nix
+++ b/nixos/modules/installer/cd-dvd/channel.nix
@@ -31,7 +31,7 @@ let
 in
 
 {
-  nix.registry.nixpkgs.flake.outPath = pkgs.path;
+  nix.registry.nixpkgs.flake.outPath = builtins.path { name = "source"; path = pkgs.path; };
   # Provide the NixOS/Nixpkgs sources in /etc/nixos.  This is required
   # for nixos-install.
   boot.postBootCommands = mkAfter
