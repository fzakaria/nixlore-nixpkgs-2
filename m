From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fancy-motd: unstable-2022-06-06 -> unstable-2022-11-08
Date: Sun, 07 Aug 2022 22:47:30 +0000
Message-ID: <185611.patch.4fd5da3781ed@nixpkgs.nixlore.dev>
In-Reply-To: <185611@nixpkgs.nixlore.dev>
References: <185611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185611/commits/4fd5da3781ed6d12a139bee1c84d17772edf130c
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/fancy-motd/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/system/fancy-motd/default.nix b/pkgs/tools/system/fancy-motd/default.nix
index f2ac62f2874a..88abb1241a71 100644
--- a/pkgs/tools/system/fancy-motd/default.nix
+++ b/pkgs/tools/system/fancy-motd/default.nix
@@ -1,21 +1,21 @@
-{ stdenv, lib, fetchFromGitHub, bc, curl, figlet, fortune, gawk, iproute2, procps }:
+{ stdenv, lib, fetchFromGitHub, bc, curl, figlet, fortune, gawk, iproute2, lm_sensors, procps }:
 
 stdenv.mkDerivation rec {
   pname = "fancy-motd";
-  version = "unstable-2022-06-06";
+  version = "unstable-2022-11-08";
 
   src = fetchFromGitHub {
     owner = "bcyran";
     repo = pname;
-    rev = "812c58f04f65053271f866f3797baa2eba7324f5";
-    sha256 = "sha256-O/euB63Dyj+NyfZK42egSEYwZhL8B0jCxSSDYoT4cpo=";
+    rev = "1573a60d780ff12f03dbff602ceaf97755910079";
+    sha256 = "sha256-mPd2aum/wsdlvEhjikeJNwZN/BArwX4h0VQROF925hg=";
   };
 
-  buildInputs = [ bc curl figlet fortune gawk iproute2 ];
+  buildInputs = [ bc curl figlet fortune gawk iproute2 lm_sensors ];
 
   postPatch = ''
     substituteInPlace motd.sh \
-      --replace 'BASE_DIR="$(dirname "$(readlink -f "$0")")"' "BASE_DIR=\"$out/lib\""
+      --replace 'BASE_DIR=$(dirname "$(readlink -f "$0")")' "BASE_DIR=\"$out/lib\""
 
     substituteInPlace modules/20-uptime \
       --replace "uptime -p" "${procps}/bin/uptime -p"
