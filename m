From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Tue, 28 Mar 2023 10:19:55 +0000
Message-ID: <221862.c1486594532@nixpkgs.nixlore.dev>
In-Reply-To: <221862@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#issuecomment-1486594532
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patch for update script:
```patch
From ee7b8de45a012c87c604cfb5bd684c526876d3cb Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?Maciej=20Kr=C3=BCger?= <mkg20001@gmail.com>
Date: Tue, 28 Mar 2023 12:15:13 +0200
Subject: [PATCH] pulsar update

---
 pkgs/applications/editors/pulsar/default.nix |  4 ++++
 pkgs/applications/editors/pulsar/update.sh   | 15 +++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100755 pkgs/applications/editors/pulsar/update.sh

diff --git a/pkgs/applications/editors/pulsar/default.nix b/pkgs/applications/editors/pulsar/default.nix
index 6df6f3b47962..2d4991eacb8d 100644
--- a/pkgs/applications/editors/pulsar/default.nix
+++ b/pkgs/applications/editors/pulsar/default.nix
@@ -144,6 +144,10 @@ stdenv.mkDerivation rec {
 
   desktopItems = [ desktopItem ];
 
+  passthru = {
+    updateScript = ./update.sh;
+  };
+
   meta = with lib; {
     description = "A Community-led Hyper-Hackable Text Editor";
     longDescription = ''
diff --git a/pkgs/applications/editors/pulsar/update.sh b/pkgs/applications/editors/pulsar/update.sh
new file mode 100755
index 000000000000..db7fa1c4171e
--- /dev/null
+++ b/pkgs/applications/editors/pulsar/update.sh
@@ -0,0 +1,15 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl common-updater-scripts gnused nix coreutils jq
+
+set -euo pipefail
+
+latestVersion="$(curl -s "https://api.github.com/repos/pulsar-edit/pulsar/releases" | jq -r ".[] | select(.prerelease == false) | .tag_name" | head -n 1 | sed "s|v||g")"
+currentVersion=$(nix-instantiate --eval -E "with import ./. {}; pulsar.version or (lib.getVersion pulsar)" | tr -d '"')
+
+if [[ "$currentVersion" == "$latestVersion" ]]; then
+  echo "pulsar is up-to-date: $currentVersion"
+  exit 0
+fi
+
+update-source-version pulsar 0 sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
+update-source-version pulsar "$latestVersion"
-- 
2.39.2


```
