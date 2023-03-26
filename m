From: "Garry Filakhtov" <filakhtov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/28] systemdStage1: disable PAM
Date: Sun, 26 Mar 2023 17:31:14 +0000
Message-ID: <223280.patch.2eeb7771f394@nixpkgs.nixlore.dev>
In-Reply-To: <223280@nixpkgs.nixlore.dev>
References: <223280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223280/commits/2eeb7771f39425296dd700c2596c760ea49e3eca
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When PAM was made optional initially, we decided to keep it enabled for stage 1, but as was later pointed out during the code review it is unnecessary, because we never use PAM in stage 1, even in network-enabled stage 1 with OpenSSH we have `UsePAM` set to `no`, so disabling it now.
---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d31a91da9328..c0d2b74bc1c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27072,7 +27072,6 @@ with pkgs;
     withCryptsetup = true;
     withFido2 = true;
     withKmod = true;
-    withPam = true;
     withTpm2Tss = true;
   };
   systemdStage1Network = systemdStage1.override {
