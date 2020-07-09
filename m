From: "Leo Gaskin" <leo.gaskin@brg-feldkirchen.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Reformat configureFlags list to span multiple lines
Date: Thu, 09 Jul 2020 10:21:48 +0000
Message-ID: <92782.patch.f41d476337de@nixpkgs.nixlore.dev>
In-Reply-To: <92782@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782/commits/f41d476337de77680015f29563f10329e80254d6
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/netdata/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index 66ee4bfc23a9..02f2a769ae79 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -70,8 +70,10 @@ in stdenv.mkDerivation rec {
       --replace 'ctypes.util.find_library("sensors")' '"${lm_sensors.out}/lib/libsensors${stdenv.hostPlatform.extensions.sharedLibrary}"'
   '';
 
-  configureFlags = [ "--localstatedir=/var" "--sysconfdir=/etc" ]
-    ++ optional withCloud "--enable-cloud";
+  configureFlags = [
+    "--localstatedir=/var"
+    "--sysconfdir=/etc"
+  ] ++ optional withCloud "--enable-cloud";
 
   postFixup = ''
     wrapProgram $out/bin/netdata-claim.sh --prefix PATH : ${openssl}/bin
