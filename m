From: "fortuneteller2k" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cryptodev: mark broken for kernels < 4.10 on aarch64
Date: Sun, 09 May 2021 01:03:05 +0000
Message-ID: <122281.patch.adc2c01a1625@nixpkgs.nixlore.dev>
In-Reply-To: <122281@nixpkgs.nixlore.dev>
References: <122281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122281/commits/adc2c01a16251cb16d8d8ae1c1f7b5af32741300
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/cryptodev/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/cryptodev/default.nix b/pkgs/os-specific/linux/cryptodev/default.nix
index f09679ba2128..cff45fd84bcd 100644
--- a/pkgs/os-specific/linux/cryptodev/default.nix
+++ b/pkgs/os-specific/linux/cryptodev/default.nix
@@ -22,6 +22,7 @@ stdenv.mkDerivation rec {
     homepage = "http://cryptodev-linux.org/";
     maintainers = with lib.maintainers; [ fortuneteller2k ];
     license = lib.licenses.gpl2Plus;
+    broken = kernel.kernelOlder "4.10" && stdenv.hostPlatform.isAarch64;
     platforms = lib.platforms.linux;
   };
 }
