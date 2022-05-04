From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.nixops: Add name
Date: Wed, 04 May 2022 13:04:34 +0000
Message-ID: <171528.patch.59eb80e83e9d@nixpkgs.nixlore.dev>
In-Reply-To: <171528@nixpkgs.nixlore.dev>
References: <171528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171528/commits/59eb80e83e9dbc75f79e87627a871f18c4175e88
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nixops/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/nixops/default.nix b/nixos/tests/nixops/default.nix
index 227b38815073..f18546e2a0df 100644
--- a/nixos/tests/nixops/default.nix
+++ b/nixos/tests/nixops/default.nix
@@ -19,6 +19,8 @@ let
   });
 
   testLegacyNetwork = { nixopsPkg }: pkgs.nixosTest ({
+    name = "nixops";
+
     nodes = {
       deployer = { config, lib, nodes, pkgs, ... }: {
         imports = [ ../../modules/installer/cd-dvd/channel.nix ];
