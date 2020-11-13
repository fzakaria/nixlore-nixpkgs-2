From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/43] haskellPackages.aeson: Fix build
Date: Fri, 13 Nov 2020 21:08:55 +0000
Message-ID: <103740.patch.c35a3fb3f729@nixpkgs.nixlore.dev>
In-Reply-To: <103740@nixpkgs.nixlore.dev>
References: <103740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103740/commits/c35a3fb3f72941b3c64420cda2270da4607a5a37
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 5c016f633f6f..99cd74c5bab9 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1416,4 +1416,7 @@ self: super: {
   # brittany release in a while and this version works with 8.10.
   # And we need to build it anyways.
   brittany = dontCheck super.hls-brittany;
+
+  # 2020-11-15: aeson 1.5.4.1 needs to new quickcheck-instances for testing
+  aeson = dontCheck super.aeson;
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
