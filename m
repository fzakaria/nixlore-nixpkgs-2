From: "thomassdk" <thomassdk@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] nftables: extend meta & add installCheck
Date: Fri, 08 Oct 2021 15:48:10 +0000
Message-ID: <140994.patch.ddb7e14a807c@nixpkgs.nixlore.dev>
In-Reply-To: <140994@nixpkgs.nixlore.dev>
References: <140994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140994/commits/ddb7e14a807cd2763906ba262cda0e0793cc8b00
X-GitHub-Login: inkpot-monkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meta added: mainProgram & longDescription
---
 pkgs/os-specific/linux/nftables/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/os-specific/linux/nftables/default.nix b/pkgs/os-specific/linux/nftables/default.nix
index e0e69adb4b6b..f2abcb65b180 100644
--- a/pkgs/os-specific/linux/nftables/default.nix
+++ b/pkgs/os-specific/linux/nftables/default.nix
@@ -40,11 +40,25 @@ stdenv.mkDerivation rec {
     ++ optional withPython "--enable-python"
     ++ optional withXtables "--with-xtables";
 
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    $out/bin/${meta.mainProgram} --help > /dev/null
+  '';
+
   meta = {
     description = "The project that aims to replace the existing {ip,ip6,arp,eb}tables framework";
     homepage = "https://netfilter.org/projects/nftables/";
     license = licenses.gpl2;
     platforms = platforms.linux;
     maintainers = with maintainers; [ izorkin ];
+    mainProgram = "nft";
+    longDescription = ''
+      nftables replaces the popular {ip,ip6,arp,eb}tables.
+      This software provides a new in-kernel packet classification framework that is based
+      on a network-specific Virtual Machine (VM) and a new nft userspace command line tool.
+      nftables reuses the existing Netfilter subsystems such as the existing hook infrastructure,
+      the connection tracking system, NAT, userspace queueing and logging subsystem.
+    '';
   };
 }
