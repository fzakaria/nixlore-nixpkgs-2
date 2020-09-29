From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/workflows: add auto label merge conflicts
Date: Tue, 29 Sep 2020 05:34:01 +0000
Message-ID: <99064.patch.8d8c51d176b6@nixpkgs.nixlore.dev>
In-Reply-To: <99064@nixpkgs.nixlore.dev>
References: <99064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99064/commits/8d8c51d176b6c4eb7e12d6f45a7d91761147374e
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg labels merge conflicts when people push to their branch, but it
doesn't relabel PRs when updates to master introduce the conflict.

The reason to have good merge conflict labeling is then you can search
and filter PRs. GitHub does not provide this feature itself,
unfortunately.

This took 1hr to run on nixpkgs, but it might be quicker depending on
how many merges to master are happening while it runs.
---
 .../workflows/auto-label-merge-conflicts.yml  | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)
 create mode 100644 .github/workflows/auto-label-merge-conflicts.yml

diff --git a/.github/workflows/auto-label-merge-conflicts.yml b/.github/workflows/auto-label-merge-conflicts.yml
new file mode 100644
index 000000000000..8d6e68f8e5e1
--- /dev/null
+++ b/.github/workflows/auto-label-merge-conflicts.yml
@@ -0,0 +1,20 @@
+# To run it manually:
+# 1. Acquire a GITHUB OAUTH token with permission edit nixos/nixpkgs labels
+# 2. Make sure the git remote origin exists and points to
+#    https://github.com/NixOS/nixpkgs.git (it doesn't work with SSH).
+# 3. Run nix-shell -p act --run "act -s GITHUB_TOKEN=xxx -j label-merge-conflict > label-merge-conflict.log"
+
+on:
+  schedule:
+    #daily
+    - cron: '0 0 * * *'
+
+jobs:
+  label-merge-conflict:
+    runs-on: ubuntu-latest
+    steps:
+      - name: Auto-label merge conflicts
+        uses: ryantm/auto-label-merge-conflicts@720e6dddd1a208158b2b880393ff54c9e905e99f
+        with:
+          CONFLICT_LABEL_NAME: "2.status: merge conflict"
+          GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
