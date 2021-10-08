From: "thomassdk" <thomassdk@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] conntrack-tools: extend meta
Date: Fri, 08 Oct 2021 15:48:12 +0000
Message-ID: <140994.patch.fc8b6ab265c3@nixpkgs.nixlore.dev>
In-Reply-To: <140994@nixpkgs.nixlore.dev>
References: <140994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140994/commits/fc8b6ab265c326d760b957b33cdfb951f678820b
X-GitHub-Login: inkpot-monkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/conntrack-tools/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/os-specific/linux/conntrack-tools/default.nix b/pkgs/os-specific/linux/conntrack-tools/default.nix
index 0b14398e58f6..fee995c4073c 100644
--- a/pkgs/os-specific/linux/conntrack-tools/default.nix
+++ b/pkgs/os-specific/linux/conntrack-tools/default.nix
@@ -25,5 +25,17 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ fpletz ];
+    mainProgram = "conntrack";
+    longDescription = ''
+       The conntrack-tools are a set of tools targeted at system administrators.
+       They are conntrack, the userspace command line interface, and conntrackd, the userspace daemon.
+       The tool conntrack provides a full featured interface that is intended to replace the old /proc/net/ip_conntrack interface.
+       Using conntrack, you can view and manage the in-kernel connection tracking state table from userspace.
+       On the other hand, conntrackd covers the specific aspects of stateful firewalls to enable highly available scenarios, and can be used as statistics collector as well.
+
+       Since 1.2.0, the conntrack-tools includes the nfct command line utility.
+       This utility only supports the nfnetlink_cttimeout by now.
+       In the long run, we expect that it will replace conntrack by providing a syntax similar to nftables.
+    '';
   };
 }
