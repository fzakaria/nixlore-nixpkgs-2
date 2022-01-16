From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hostapd: patch SAE/EAP-pwd side-channel attack update 2
Date: Sun, 16 Jan 2022 22:21:32 +0000
Message-ID: <155268.patch.145cfeb353b7@nixpkgs.nixlore.dev>
In-Reply-To: <155268@nixpkgs.nixlore.dev>
References: <155268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155268/commits/145cfeb353b76cf2a1928028133c3e1a3f13e7e2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/hostapd/default.nix | 23 ++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/os-specific/linux/hostapd/default.nix b/pkgs/os-specific/linux/hostapd/default.nix
index 5d4edc4f7e76..59b868c2efd6 100644
--- a/pkgs/os-specific/linux/hostapd/default.nix
+++ b/pkgs/os-specific/linux/hostapd/default.nix
@@ -49,6 +49,29 @@ stdenv.mkDerivation rec {
       url = "https://w1.fi/cgit/hostap/patch/?id=a0541334a6394f8237a4393b7372693cd7e96f15";
       sha256 = "1gbhlz41x1ar1hppnb76pqxj6vimiypy7c4kq6h658637s4am3xg";
     })
+    # SAE/EAP-pwd side-channel attack update 2
+    # https://w1.fi/security/2022-1/
+    (fetchurl {
+      name = "0001-crypto-Add-more-bignum-EC-helper-functions.patch";
+      url = "https://w1.fi/security/2022-1/0001-crypto-Add-more-bignum-EC-helper-functions.patch";
+      sha256 = "0gq14p4vrg4sn8dhqylidjrcm2y4v1pj758k6zin61nvfy9b9xrl";
+    })
+    (fetchurl {
+      name = "0002-dragonfly-Add-sqrt-helper-function.patch";
+      url = "https://w1.fi/security/2022-1/0002-dragonfly-Add-sqrt-helper-function.patch";
+      sha256 = "0jwdrb3lvazryahr4vkp4mgfx9699c63bknllvaw4kkc0ashvql4";
+    })
+    (fetchurl {
+      name = "0003-SAE-Derive-the-y-coordinate-for-PWE-with-own-impleme.patch";
+      url = "https://w1.fi/security/2022-1/0003-SAE-Derive-the-y-coordinate-for-PWE-with-own-impleme.patch";
+      sha256 = "09fmnvnl64gp17hxf1kz6aza6zjn2zxvmp7i917yssjc27n3ag6f";
+    })
+    (fetchurl {
+      name = "0004-EAP-pwd-Derive-the-y-coordinate-for-PWE-with-own-imp.patch";
+      url = "https://w1.fi/security/2022-1/0004-EAP-pwd-Derive-the-y-coordinate-for-PWE-with-own-imp.patch";
+      sha256 = "17lya82bq923lvxafnb80xvmw0v1z8l56dbgnbllwz79zzzsxdfn";
+    })
+
   ];
 
   outputs = [ "out" "man" ];
