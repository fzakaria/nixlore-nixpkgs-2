From: "Kazutoshi Noguchi" <noguchi.kazutosi+Az0Gjft4@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] softether: 4.38 -> 4.42
Date: Thu, 10 Aug 2023 05:25:14 +0000
Message-ID: <248287.patch.176ae22027e1@nixpkgs.nixlore.dev>
In-Reply-To: <248287@nixpkgs.nixlore.dev>
References: <248287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248287/commits/176ae22027e1792e8a1529bade8af84ee9cdd092
X-GitHub-Login: ngkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also added the updateScript.

Fixes CVE-2023-27395, CVE-2023-22325, CVE-2023-32275, CVE-2023-27516, CVE-2023-32634, and CVE-2023-31192.
---
 pkgs/servers/softether/default.nix | 16 ++++++++++------
 pkgs/servers/softether/update.sh   | 27 +++++++++++++++++++++++++++
 2 files changed, 37 insertions(+), 6 deletions(-)
 create mode 100755 pkgs/servers/softether/update.sh

diff --git a/pkgs/servers/softether/default.nix b/pkgs/servers/softether/default.nix
index 2f80afc3701b..338933e10bc3 100644
--- a/pkgs/servers/softether/default.nix
+++ b/pkgs/servers/softether/default.nix
@@ -1,15 +1,17 @@
-{ lib, stdenv, fetchurl
+{ lib, stdenv, fetchFromGitHub
 , openssl, readline, ncurses, zlib
 , dataDir ? "/var/lib/softether" }:
 
 stdenv.mkDerivation rec {
   pname = "softether";
-  version = "4.38";
-  build = "9760";
+  version = "4.42";
+  build = "9798";
 
-  src = fetchurl {
-    url = "https://github.com/SoftEtherVPN/SoftEtherVPN_Stable/releases/download/v${version}-${build}-rtm/softether-src-v${version}-${build}-rtm.tar.gz";
-    sha256 = "0d8zahi9lkv72jh8yj66pwrsi4451vk113d3khzrzgbic6s2i0g6";
+  src = fetchFromGitHub {
+    owner = "SoftEtherVPN";
+    repo = "SoftEtherVPN_Stable";
+    rev = "v${version}-${build}-rtm";
+    sha256 = "uSI5IV/Xhu+jnjVUWbYizTcSiOkG7N8IjQPPUSJby+I=";
   };
 
   buildInputs = [ openssl readline ncurses zlib ];
@@ -28,6 +30,8 @@ stdenv.mkDerivation rec {
       Makefile
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = with lib; {
     description = "An Open-Source Free Cross-platform Multi-protocol VPN Program";
     homepage = "https://www.softether.org/";
diff --git a/pkgs/servers/softether/update.sh b/pkgs/servers/softether/update.sh
new file mode 100755
index 000000000000..d00e0e253e4c
--- /dev/null
+++ b/pkgs/servers/softether/update.sh
@@ -0,0 +1,27 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnugrep gnused jq nix-prefetch-github
+
+set -euo pipefail
+cd "$(dirname "$0")"
+
+pname=softether
+owner=SoftEtherVPN
+repo=SoftEtherVPN_Stable
+
+nixpkgs="$(git rev-parse --show-toplevel)"
+current_ver=$(nix-instantiate --eval -E "(import \"$nixpkgs\" { config = {}; overlays = []; }).${pname}.version" | tr -d '"')
+latest_tag=$(curl -s "https://api.github.com/repos/$owner/$repo/tags" | jq -r ".[].name" | grep -- "-rtm" | head -n1)
+latest_ver=$(sed -E 's/v(.+)-.+-rtm/\1/' <<<"$latest_tag")
+latest_build=$(sed -E 's/v.+-(.+)-rtm/\1/' <<<"$latest_tag")
+
+if [[ $current_ver == $latest_ver ]]; then
+  echo "Already at latest version $latest_ver"
+  exit 0
+fi
+echo "New version: $latest_ver"
+
+newhash=$(nix-prefetch-github --json "$owner" "$repo" --rev "$latest_tag" | jq -r .sha256)
+
+sed -i "s#version = \".*\"#version = \"$latest_ver\"#" default.nix
+sed -i "s#build = \".*\"#build = \"$latest_build\"#" default.nix
+sed -i "s#sha256 = \".*\"#sha256 = \"$newhash\"#" default.nix
