From: "Leo Gaskin" <leo.gaskin@brg-feldkirchen.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Update build script for new Netdata version
Date: Thu, 09 Jul 2020 10:21:51 +0000
Message-ID: <92782.patch.edc637fc444e@nixpkgs.nixlore.dev>
In-Reply-To: <92782@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782/commits/edc637fc444e3df3db66d7fb937e021d05ab8e8f
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Marc Schmitt <marc.schmitt@risson.space>
---
 pkgs/tools/system/netdata/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index 8e29bbce63ba..1ea23905b6a2 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -64,7 +64,6 @@ in stdenv.mkDerivation rec {
   preConfigure = optionalString withCloud ''
     mkdir -p externaldeps
     cp -r "${mosquitto}/lib" externaldeps/mosquitto
-    cp -r "${libwebsockets_3_2}/lib" externaldeps/libwebsockets
   '' + optionalString (!stdenv.isDarwin) ''
     substituteInPlace collectors/python.d.plugin/python_modules/third_party/lm_sensors.py \
       --replace 'ctypes.util.find_library("sensors")' '"${lm_sensors.out}/lib/libsensors${stdenv.hostPlatform.extensions.sharedLibrary}"'
