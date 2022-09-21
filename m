From: "mdarocha" <git@mdarocha.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eventstore: add updateScript
Date: Wed, 21 Sep 2022 14:27:17 +0000
Message-ID: <192257.patch.2cd8c29a7583@nixpkgs.nixlore.dev>
In-Reply-To: <192257@nixpkgs.nixlore.dev>
References: <192257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192257/commits/2cd8c29a758383d5fbe831193dff30c0defc06ec
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/eventstore/default.nix |  2 ++
 pkgs/servers/nosql/eventstore/updater.sh  | 23 +++++++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100755 pkgs/servers/nosql/eventstore/updater.sh

diff --git a/pkgs/servers/nosql/eventstore/default.nix b/pkgs/servers/nosql/eventstore/default.nix
index f0e4fca7dfd8..177525700b6a 100644
--- a/pkgs/servers/nosql/eventstore/default.nix
+++ b/pkgs/servers/nosql/eventstore/default.nix
@@ -71,6 +71,8 @@ buildDotnetModule rec {
     kill "$PID";
   '';
 
+  passthru.updateScript = ./updater.sh;
+
   meta = with lib; {
     homepage = "https://geteventstore.com/";
     description = "Event sourcing database with processing logic in JavaScript";
diff --git a/pkgs/servers/nosql/eventstore/updater.sh b/pkgs/servers/nosql/eventstore/updater.sh
new file mode 100755
index 000000000000..85be2c8aa8cc
--- /dev/null
+++ b/pkgs/servers/nosql/eventstore/updater.sh
@@ -0,0 +1,23 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts
+# shellcheck shell=bash
+
+set -euo pipefail
+
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+deps_file="$(realpath "./deps.nix")"
+
+new_version="$(curl -s "https://api.github.com/repos/EventStore/EventStore/releases/latest" | jq -r '.name')"
+new_version="${new_version#oss-v}"
+old_version="$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./default.nix)"
+
+if [[ "$new_version" == "$old_version" ]]; then
+  echo "Already up to date!"
+  exit 0
+fi
+
+cd ../../../..
+update-source-version eventstore "${new_version//v}"
+
+$(nix-build -A eventstore.fetch-deps --no-out-link) "$deps_file"
