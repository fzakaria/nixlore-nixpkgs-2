From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhcp: mark eol and recommend alternatives
Date: Tue, 09 May 2023 13:32:33 +0000
Message-ID: <230873.patch.df6d3677639f@nixpkgs.nixlore.dev>
In-Reply-To: <230873@nixpkgs.nixlore.dev>
References: <230873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230873/commits/df6d3677639f6f013b607f0ab36792fcbc7bdf87
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.isc.org/blogs/isc-dhcp-eol/
---
 pkgs/tools/networking/dhcp/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/dhcp/default.nix b/pkgs/tools/networking/dhcp/default.nix
index 757a7208c4d2..b3fdaa9a4d20 100644
--- a/pkgs/tools/networking/dhcp/default.nix
+++ b/pkgs/tools/networking/dhcp/default.nix
@@ -97,6 +97,8 @@ stdenv.mkDerivation rec {
     homepage = "https://www.isc.org/dhcp/";
     license = licenses.mpl20;
     platforms = platforms.unix;
-    knownVulnerabilities = lib.optional (withClient || withRelay) "The client and relay component of the dhcp package have reached their end of life";
+    knownVulnerabilities = [
+      "The ISC DHCP suite has reached its end of life at the end of 2022. Migrate to kea (relay, server), systemd-networkd (client, server), dhcpcd (client), dnsmasq (server)"
+    ];
   };
 }
