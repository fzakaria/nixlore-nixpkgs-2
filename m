From: "squalus" <squalus@squalus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpPPPoE: support cross compile
Date: Thu, 12 May 2022 22:05:43 +0000
Message-ID: <172773.patch.67cb26b790e9@nixpkgs.nixlore.dev>
In-Reply-To: <172773@nixpkgs.nixlore.dev>
References: <172773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172773/commits/67cb26b790e9d8e728de0ece8b8b5bc82152a696
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- prevent a configure time check from running. provided an answer that
  works for x86_64-linux and aarch64-linux
- point the makefile to the correct ar tool
---
 pkgs/tools/networking/rp-pppoe/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/networking/rp-pppoe/default.nix b/pkgs/tools/networking/rp-pppoe/default.nix
index 572625651e9a..e58c25766810 100644
--- a/pkgs/tools/networking/rp-pppoe/default.nix
+++ b/pkgs/tools/networking/rp-pppoe/default.nix
@@ -16,11 +16,16 @@ stdenv.mkDerivation rec {
     cd src
     export PPPD=${ppp}/sbin/pppd
   '';
+
+  configureFlags = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [ "rpppoe_cv_pack_bitfields=rev" ];
+
   postConfigure = ''
     sed -i Makefile -e 's@DESTDIR)/etc/ppp@out)/etc/ppp@'
     sed -i Makefile -e 's@PPPOESERVER_PPPD_OPTIONS=@&$(out)@'
   '';
 
+  makeFlags = [ "AR:=$(AR)" ];
+
   meta = with lib; {
     description = "Roaring Penguin Point-to-Point over Ethernet tool";
     platforms = platforms.linux;
