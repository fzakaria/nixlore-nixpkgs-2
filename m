From: "tshaynik" <tshaynik@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] jicofo: add passthru.updateScript
Date: Thu, 09 Sep 2021 17:26:17 +0000
Message-ID: <137202.patch.3646ad3900bd@nixpkgs.nixlore.dev>
In-Reply-To: <137202@nixpkgs.nixlore.dev>
References: <137202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137202/commits/3646ad3900bd85117347e4f13c72c113f4de27e8
X-GitHub-Login: tshaynik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jicofo/default.nix |  2 ++
 pkgs/servers/jicofo/update.sh   | 12 ++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100755 pkgs/servers/jicofo/update.sh

diff --git a/pkgs/servers/jicofo/default.nix b/pkgs/servers/jicofo/default.nix
index 37b5a1bfaa38..be774e6e5b1e 100644
--- a/pkgs/servers/jicofo/default.nix
+++ b/pkgs/servers/jicofo/default.nix
@@ -32,6 +32,8 @@ stdenv.mkDerivation {
     single-node-smoke-test = nixosTests.jitsi-meet;
   };
 
+  passthru.updateScript = ./update.sh;
+
   meta = with lib; {
     description = "A server side focus component used in Jitsi Meet conferences";
     longDescription = ''
diff --git a/pkgs/servers/jicofo/update.sh b/pkgs/servers/jicofo/update.sh
new file mode 100755
index 000000000000..538e17d93da7
--- /dev/null
+++ b/pkgs/servers/jicofo/update.sh
@@ -0,0 +1,12 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl pup common-updater-scripts
+
+set -eu -o pipefail
+
+version="$(curl https://download.jitsi.org/stable/ | \
+    pup 'a[href] text{}' | \
+    awk -F'[_-]' '/jicofo/ {printf $2"-"$3"\n"}' | \
+    sort -u | \
+    tail -n 1)"
+
+update-source-version jicofo "$version"
