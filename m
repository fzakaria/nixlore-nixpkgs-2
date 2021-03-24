From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] wpa_supplicant: add CVE-ID for P2P provision discovery proccessing vuln.
Date: Wed, 24 Mar 2021 17:48:50 +0000
Message-ID: <117496.patch.894b7be470e0@nixpkgs.nixlore.dev>
In-Reply-To: <117496@nixpkgs.nixlore.dev>
References: <117496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117496/commits/894b7be470e0f364ceac3025ac45402fefade95c
X-GitHub-Login: periodic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6a0b4ab7bede541a31371d7607a6df968c9a05a0)
---
 pkgs/os-specific/linux/wpa_supplicant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/wpa_supplicant/default.nix b/pkgs/os-specific/linux/wpa_supplicant/default.nix
index 9a6623eb0c26..947e75a3256c 100644
--- a/pkgs/os-specific/linux/wpa_supplicant/default.nix
+++ b/pkgs/os-specific/linux/wpa_supplicant/default.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
     })
     # P2P: Fix a corner case in peer addition based on PD Request (https://w1.fi/security/2021-1/)
     (fetchurl {
+      name = "CVE-2021-27803.patch";
       url = "https://w1.fi/security/2021-1/0001-P2P-Fix-a-corner-case-in-peer-addition-based-on-PD-R.patch";
       sha256 = "04cnds7hmbqc44jasabjvrdnh66i5hwvk2h2m5z94pmgbzncyh3z";
     })
