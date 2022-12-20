From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openvswitch-lts: Mark known vulnerable
Date: Tue, 20 Dec 2022 22:43:15 +0000
Message-ID: <207055.patch.d0b452290c9d@nixpkgs.nixlore.dev>
In-Reply-To: <207055@nixpkgs.nixlore.dev>
References: <207055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207055/commits/d0b452290c9d2127db2f9b59bc441554040b4fba
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.openwall.com/lists/oss-security/2022/12/20/2
---
 pkgs/os-specific/linux/openvswitch/lts.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/openvswitch/lts.nix b/pkgs/os-specific/linux/openvswitch/lts.nix
index 15c6c05b0613..f9842cff0361 100644
--- a/pkgs/os-specific/linux/openvswitch/lts.nix
+++ b/pkgs/os-specific/linux/openvswitch/lts.nix
@@ -77,5 +77,8 @@ in stdenv.mkDerivation rec {
     homepage = "https://www.openvswitch.org/";
     license = licenses.asl20;
     maintainers = with maintainers; [ netixx kmcopper ];
+    knownVulnerabilities = [
+      "LLDP undervflow while parsing malformed Auto Attach TLV, see https://www.openwall.com/lists/oss-security/2022/12/20/2."
+    ];
   };
 }
