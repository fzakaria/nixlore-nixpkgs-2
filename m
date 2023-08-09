From: "CamoCatX" <69330490+CamoCatX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update hardened.nix
Date: Wed, 09 Aug 2023 02:18:36 +0000
Message-ID: <248060.patch.2f00d6f72097@nixpkgs.nixlore.dev>
In-Reply-To: <248060@nixpkgs.nixlore.dev>
References: <248060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248060/commits/2f00d6f72097a1bb2228685a78ca87d20b602881
X-GitHub-Login: CamoCatX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/hardened.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
index 2b880bd079e5..41873c457fdc 100644
--- a/nixos/modules/profiles/hardened.nix
+++ b/nixos/modules/profiles/hardened.nix
@@ -114,10 +114,8 @@ with lib;
   # Ignore outgoing ICMP redirects (this is ipv4 only)
   boot.kernel.sysctl."net.ipv4.conf.all.send_redirects" = mkDefault false;
   boot.kernel.sysctl."net.ipv4.conf.default.send_redirects" = mkDefault false;
-  
   # Disabling this so  an attacker cannot gain root access by passing init=/bin/sh as a kernel parameter.
   boot.loader.systemd-boot.editor = false;
- 
   # Coredump gives infomation (sometimes sensitive) during crash, it also slows down the system.
   systemd.coredump.enable = false; 
 }
