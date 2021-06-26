From: "fortuneteller2k" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linux_xanmod: make tickless
Date: Sat, 26 Jun 2021 15:58:00 +0000
Message-ID: <128218.patch.d42b474644c2@nixpkgs.nixlore.dev>
In-Reply-To: <128218@nixpkgs.nixlore.dev>
References: <128218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128218/commits/d42b474644c28de28270f03530c78fdbd8df18d3
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a62ca771983e1183263bd3068bba1459dc02017f)
---
 pkgs/os-specific/linux/kernel/linux-xanmod.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/linux-xanmod.nix b/pkgs/os-specific/linux/kernel/linux-xanmod.nix
index 4fd373c9081c..b886503c29d5 100644
--- a/pkgs/os-specific/linux/kernel/linux-xanmod.nix
+++ b/pkgs/os-specific/linux/kernel/linux-xanmod.nix
@@ -18,6 +18,7 @@ buildLinux (args // rec {
   structuredExtraConfig = with lib.kernel; {
     PREEMPT = lib.mkForce yes;
     PREEMPT_VOLUNTARY = lib.mkForce no;
+    NO_HZ_FULL = yes;
   };
 
   extraMeta = {
