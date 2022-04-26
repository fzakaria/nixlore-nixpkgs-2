From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpcap: move dev things to extra output
Date: Tue, 26 Apr 2022 12:50:49 +0000
Message-ID: <170415.patch.c96b21c78be0@nixpkgs.nixlore.dev>
In-Reply-To: <170415@nixpkgs.nixlore.dev>
References: <170415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170415/commits/c96b21c78be0c5f954ac7fc218c5fadb683656dd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libpcap/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/libpcap/default.nix b/pkgs/development/libraries/libpcap/default.nix
index f3d3587c14fa..dbf494374cbb 100644
--- a/pkgs/development/libraries/libpcap/default.nix
+++ b/pkgs/development/libraries/libpcap/default.nix
@@ -6,6 +6,8 @@ stdenv.mkDerivation rec {
   pname = "libpcap";
   version = "1.10.1";
 
+  outputs = [ "out" "dev" ];
+
   src = fetchurl {
     url = "https://www.tcpdump.org/release/${pname}-${version}.tar.gz";
     sha256 = "sha256-7ShfSsyvBTRPkJdXV7Pb/ncrpB0cQBwmSLf6RbcRvdQ=";
@@ -27,6 +29,8 @@ stdenv.mkDerivation rec {
     if [ "$dontDisableStatic" -ne "1" ]; then
       rm -f $out/lib/libpcap.a
     fi
+
+    moveToOutput "bin/pcap-config" "$dev"
   '';
 
   meta = {
