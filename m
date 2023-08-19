From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] etlegacy: disable `fortify` to have fully working binaries
Date: Sat, 19 Aug 2023 20:37:02 +0000
Message-ID: <250249.patch.eab7a24373dc@nixpkgs.nixlore.dev>
In-Reply-To: <250249@nixpkgs.nixlore.dev>
References: <250249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250249/commits/eab7a24373dcfbb1af49e4730a1dc40dd46df3b6
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/etlegacy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/etlegacy/default.nix b/pkgs/games/etlegacy/default.nix
index 0b773dc162bc..d13ac5d52613 100644
--- a/pkgs/games/etlegacy/default.nix
+++ b/pkgs/games/etlegacy/default.nix
@@ -118,6 +118,8 @@ in
       makeWrapper $out/bin/etlded.* $out/bin/etlded
     '';
 
+    hardeningDisable = [ "fortify" ];
+
     meta = with lib; {
       description = "ET: Legacy is an open source project based on the code of Wolfenstein: Enemy Territory which was released in 2010 under the terms of the GPLv3 license";
       homepage = "https://etlegacy.com";
