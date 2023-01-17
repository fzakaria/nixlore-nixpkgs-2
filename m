From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tests.kernel-config: remove test that wasn't being run
Date: Tue, 17 Jan 2023 18:02:24 +0000
Message-ID: <211260.patch.44425dc5ab5d@nixpkgs.nixlore.dev>
In-Reply-To: <211260@nixpkgs.nixlore.dev>
References: <211260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211260/commits/44425dc5ab5dc22559582dfdee1c537630e9b0c9
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it doesn't seem necessary anymore
---
 pkgs/test/kernel.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/test/kernel.nix b/pkgs/test/kernel.nix
index 051afa7c5113..2ccd188b1edb 100644
--- a/pkgs/test/kernel.nix
+++ b/pkgs/test/kernel.nix
@@ -32,11 +32,6 @@ let
     { "NIXOS_TEST_BOOLEAN"  = lib.mkDefault no; }
   ];
 
-  optionalNoWins = mkMerge [
-    { NIXOS_FAKE_USB_DEBUG = option yes;}
-    { NIXOS_FAKE_USB_DEBUG = yes;}
-  ];
-
   allOptionalRemainOptional = mkMerge [
     { NIXOS_FAKE_USB_DEBUG = option yes;}
     { NIXOS_FAKE_USB_DEBUG = option yes;}
