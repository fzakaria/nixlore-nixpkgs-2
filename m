From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icinga2: Fix path to icinga2 binary
Date: Fri, 19 Nov 2021 10:47:34 +0000
Message-ID: <146606.patch.52188a4cbf2e@nixpkgs.nixlore.dev>
In-Reply-To: <146606@nixpkgs.nixlore.dev>
References: <146606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146606/commits/52188a4cbf2e5bbc09c0d7c8a8a328a0c1a74a0f
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I broke it in my LTO PR :-(
---
 pkgs/servers/monitoring/icinga2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/icinga2/default.nix b/pkgs/servers/monitoring/icinga2/default.nix
index b85cccf18386..f1ba40574837 100644
--- a/pkgs/servers/monitoring/icinga2/default.nix
+++ b/pkgs/servers/monitoring/icinga2/default.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
 
     # Get rid of sbin
     sed -i 's/sbin/bin/g' $out/lib/icinga2/safe-reload
-    sed -i 's/sbin/bin/g' $out/bin/icinga2
+    sed -i "2s:.*:ICINGA2_BIN=$out/bin/icinga2:" $out/bin/icinga2
     rm $out/sbin
 
     ${lib.optionalString withMysql ''
