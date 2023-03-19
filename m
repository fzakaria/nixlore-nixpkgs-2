From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] linux_testing_bcachefs: mark broken on aarch64
Date: Sun, 19 Mar 2023 15:56:22 +0000
Message-ID: <222035.patch.f02f7413dd07@nixpkgs.nixlore.dev>
In-Reply-To: <222035@nixpkgs.nixlore.dev>
References: <222035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222035/commits/f02f7413dd0792f6deeb652bef3941d5ea40edda
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
index 39cb461c87e9..b6f897b024e0 100644
--- a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
+++ b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , fetchpatch
 , kernel
 , commitDate ? "2023-02-01"
@@ -16,6 +17,7 @@
 
   extraMeta = {
     branch = "master";
+    broken = stdenv.isAarch64;
     maintainers = with lib.maintainers; [ davidak Madouura pedrohlc ];
   };
 
