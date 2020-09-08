From: =?utf-8?q?Andr=C3=A9_Silva?= <andre.beat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_zen: enable bfq io scheduler
Date: Tue, 08 Sep 2020 00:44:24 +0000
Message-ID: <97409.patch.89b0c464fe50@nixpkgs.nixlore.dev>
In-Reply-To: <97409@nixpkgs.nixlore.dev>
References: <97409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97409/commits/89b0c464fe504861765e157531894919bdc6d752
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-zen.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/linux-zen.nix b/pkgs/os-specific/linux/kernel/linux-zen.nix
index 8dea4c170925..4d932e11a6a6 100644
--- a/pkgs/os-specific/linux/kernel/linux-zen.nix
+++ b/pkgs/os-specific/linux/kernel/linux-zen.nix
@@ -20,4 +20,8 @@ buildLinux (args // {
     maintainers = with stdenv.lib.maintainers; [ atemu ];
   };
 
+  extraConfig = ''
+    IOSCHED_BFQ y
+  '';
+
 } // (args.argsOverride or {}))
