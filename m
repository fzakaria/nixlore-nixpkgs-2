From: "tshaynik" <tshaynik@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] jicofo: add passthru.updateScript
Date: Thu, 09 Sep 2021 17:26:18 +0000
Message-ID: <137202.patch.98d9d6fe9c88@nixpkgs.nixlore.dev>
In-Reply-To: <137202@nixpkgs.nixlore.dev>
References: <137202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137202/commits/98d9d6fe9c88e4b58cf02295c2982bb582482322
X-GitHub-Login: tshaynik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jibri/default.nix |  2 ++
 pkgs/servers/jibri/update.sh   | 12 ++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100755 pkgs/servers/jibri/update.sh

diff --git a/pkgs/servers/jibri/default.nix b/pkgs/servers/jibri/default.nix
index 39377e09964b..91d6a7ddf040 100644
--- a/pkgs/servers/jibri/default.nix
+++ b/pkgs/servers/jibri/default.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = with lib; {
     description = "JItsi BRoadcasting Infrastructure";
     longDescription = ''
diff --git a/pkgs/servers/jibri/update.sh b/pkgs/servers/jibri/update.sh
new file mode 100755
index 000000000000..9606a5170c1a
--- /dev/null
+++ b/pkgs/servers/jibri/update.sh
@@ -0,0 +1,12 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl pup common-updater-scripts
+
+set -eu -o pipefail
+
+version="$(curl https://download.jitsi.org/stable/ | \
+    pup 'a[href] text{}' | \
+    awk -F'[_-]' '/jibri/ {printf $2"-"$3"-"$4"\n"}' | \
+    sort -u | \
+    tail -n 1)"
+
+update-source-version jibri "$version"
