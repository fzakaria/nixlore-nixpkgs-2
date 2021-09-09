From: "tshaynik" <tshaynik@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] jitsi-meet: add passthru.updateScript
Date: Thu, 09 Sep 2021 17:26:19 +0000
Message-ID: <137202.patch.fcc29f959968@nixpkgs.nixlore.dev>
In-Reply-To: <137202@nixpkgs.nixlore.dev>
References: <137202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137202/commits/fcc29f9599681ecc201208c2409ae82f0737ee4e
X-GitHub-Login: tshaynik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pull version number from stable releases, to ensure
that the latest stable release is used.
---
 pkgs/servers/web-apps/jitsi-meet/default.nix |  2 ++
 pkgs/servers/web-apps/jitsi-meet/update.sh   | 12 ++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100755 pkgs/servers/web-apps/jitsi-meet/update.sh

diff --git a/pkgs/servers/web-apps/jitsi-meet/default.nix b/pkgs/servers/web-apps/jitsi-meet/default.nix
index cfe00e59a2ed..70d91dba5c9e 100644
--- a/pkgs/servers/web-apps/jitsi-meet/default.nix
+++ b/pkgs/servers/web-apps/jitsi-meet/default.nix
@@ -22,6 +22,8 @@ stdenv.mkDerivation rec {
     single-host-smoke-test = nixosTests.jitsi-meet;
   };
 
+  passthru.updateScript = ./update.sh;
+
   meta = with lib; {
     description = "Secure, Simple and Scalable Video Conferences";
     longDescription = ''
diff --git a/pkgs/servers/web-apps/jitsi-meet/update.sh b/pkgs/servers/web-apps/jitsi-meet/update.sh
new file mode 100755
index 000000000000..9c80fa4e6039
--- /dev/null
+++ b/pkgs/servers/web-apps/jitsi-meet/update.sh
@@ -0,0 +1,12 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl pup common-updater-scripts
+
+set -eu -o pipefail
+
+version="$(curl https://download.jitsi.org/stable/ | \
+    pup 'a[href] text{}' | \
+    awk -F'[_-]' '/jitsi-meet-web_/ {printf $4"\n"}' | \
+    sort -u | \
+    tail -n 1)"
+
+update-source-version jitsi-meet "$version"
