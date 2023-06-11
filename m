From: "dark-ether" <henrique.hsa2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix gi-graphene
Date: Sun, 11 Jun 2023 13:16:52 +0000
Message-ID: <237195.patch.5657ba4ae8a1@nixpkgs.nixlore.dev>
In-Reply-To: <237195@nixpkgs.nixlore.dev>
References: <237195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237195/commits/5657ba4ae8a1fe2f38a7faadce8833a47446529b
X-GitHub-Login: dark-ether
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 94e4e6f14209..31ff7b61321f 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2633,4 +2633,5 @@ self: super: {
     url = "https://github.com/vincenthz/hs-gauge/commit/3d7776f41187c70c4f0b4517e6a7dde10dc02309.patch";
     hash = "sha256-4osUMo0cvTvyDTXF8lY9tQbFqLywRwsc3RkHIhqSriQ=";
   }) super.gauge;
+  gi-graphene = markUnbroken (addBuildDepend pkgs.graphene super.gi-graphene);
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
