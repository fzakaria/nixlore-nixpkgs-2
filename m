From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] arm-trusted-firmware: set HOSTCC to CC_FOR_BUILD
Date: Tue, 08 Aug 2023 11:06:05 +0000
Message-ID: <247922.patch.6d0871ab2842@nixpkgs.nixlore.dev>
In-Reply-To: <247922@nixpkgs.nixlore.dev>
References: <247922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247922/commits/6d0871ab284223fa396805cce5d9de0bda404c1f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

arm-trusted-firmware assumes that HOSTCC is `gcc` which is not
necessarily the case.
---
 pkgs/misc/arm-trusted-firmware/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
index ee7fedbedbe8..06a1fe677a6b 100644
--- a/pkgs/misc/arm-trusted-firmware/default.nix
+++ b/pkgs/misc/arm-trusted-firmware/default.nix
@@ -52,6 +52,7 @@ let
     buildInputs = [ openssl ];
 
     makeFlags = [
+      "HOSTCC=$(CC_FOR_BUILD)"
       "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
       # binutils 2.39 regression
       # `warning: /build/source/build/rk3399/release/bl31/bl31.elf has a LOAD segment with RWX permissions`
