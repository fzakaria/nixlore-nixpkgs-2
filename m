From: "Robert K. Bell" <robert.k.bell@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cypress: add updateScript
Date: Sat, 23 Jan 2021 03:03:27 +0000
Message-ID: <110562.patch.57454d5d19d1@nixpkgs.nixlore.dev>
In-Reply-To: <110562@nixpkgs.nixlore.dev>
References: <110562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110562/commits/57454d5d19d187a72c6d6c6c7302bd9e49f02442
X-GitHub-Login: r-k-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/cypress/default.nix |  2 ++
 pkgs/development/web/cypress/update.sh   | 10 ++++++++++
 2 files changed, 12 insertions(+)
 create mode 100755 pkgs/development/web/cypress/update.sh

diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
index e05a320f63bb..a4046c37abe4 100644
--- a/pkgs/development/web/cypress/default.nix
+++ b/pkgs/development/web/cypress/default.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "1m52v6hhblrjji9c5885bn5qq0xlaw36krbmqfac7fhgsxmkxd2h";
   };
 
+  passthru.updateScript = ./update.sh;
+
   # don't remove runtime deps
   dontPatchELF = true;
 
diff --git a/pkgs/development/web/cypress/update.sh b/pkgs/development/web/cypress/update.sh
new file mode 100755
index 000000000000..f8389b517c32
--- /dev/null
+++ b/pkgs/development/web/cypress/update.sh
@@ -0,0 +1,10 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts curl jq
+
+set -euo pipefail
+
+basedir="$(git rev-parse --show-toplevel)"
+version="$(curl -sL https://cdn.cypress.io/desktop/ | jq '.version' --raw-output)"
+
+cd "$basedir"
+update-source-version cypress "$version"
