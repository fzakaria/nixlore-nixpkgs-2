From: "Garry Filakhtov" <filakhtov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] systemdStage1: disable PAM
Date: Fri, 24 Feb 2023 16:21:14 +0000
Message-ID: <218044.patch.68cd5bdc83d0@nixpkgs.nixlore.dev>
In-Reply-To: <218044@nixpkgs.nixlore.dev>
References: <218044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218044/commits/68cd5bdc83d0e2c77895a1e6747e0db6cc291019
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When PAM was made optional initially, we decided to keep it enabled for stage 1, but as was later pointed out during the code review it is unnecessary, because we never use PAM in stage 1, even in network-enabled stage 1 with OpenSSH we have `UsePAM` set to `no`, so disabling it now.
---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5064548b20c5..a03562b58965 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26921,7 +26921,6 @@ with pkgs;
     withCryptsetup = true;
     withFido2 = true;
     withKmod = true;
-    withPam = true;
     withTpm2Tss = true;
   };
   systemdStage1Network = systemdStage1.override {
