From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Improve update.sh script to fetch latest version automatically
Date: Wed, 30 Aug 2023 06:40:27 +0000
Message-ID: <252278.patch.ce371a2c9629@nixpkgs.nixlore.dev>
In-Reply-To: <252278@nixpkgs.nixlore.dev>
References: <252278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252278/commits/ce371a2c962977274428c63c4e45dc1b69c6378d
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jupyter-kernels/iruby/update.sh           | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/jupyter-kernels/iruby/update.sh b/pkgs/applications/editors/jupyter-kernels/iruby/update.sh
index 03c0687bd5fda..efd4e5d4d6d91 100755
--- a/pkgs/applications/editors/jupyter-kernels/iruby/update.sh
+++ b/pkgs/applications/editors/jupyter-kernels/iruby/update.sh
@@ -1,6 +1,13 @@
-#!/usr/bin/env sh
+#!/usr/bin/env bash
 
-# First, manually update Gemfile
+set -eu -o pipefail
+
+cd "$(dirname "$0")"
+
+# Update Gemfile with the latest iruby version
+echo "source 'https://rubygems.org'" > Gemfile
+echo -n "gem 'iruby', " >> Gemfile
+nix shell .#curl -c curl https://rubygems.org/api/v1/gems/iruby.json | nix shell .#jq -c jq .version >> Gemfile
 
 # Regenerate Gemfile.lock
 nix shell .#bundler -c bundle lock
