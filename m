From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add shellcheck (via reviewdog) GitHub Action
Date: Wed, 02 Dec 2020 02:38:05 +0000
Message-ID: <105641.patch.7d9ee5ee5fae@nixpkgs.nixlore.dev>
In-Reply-To: <105641@nixpkgs.nixlore.dev>
References: <105641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105641/commits/7d9ee5ee5fae48c23c889c86a958b8b8b80f5957
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/reviewdog.yml | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)
 create mode 100644 .github/workflows/reviewdog.yml

diff --git a/.github/workflows/reviewdog.yml b/.github/workflows/reviewdog.yml
new file mode 100644
index 000000000000..a001c54cf3ba
--- /dev/null
+++ b/.github/workflows/reviewdog.yml
@@ -0,0 +1,17 @@
+name: reviewdog
+on: [pull_request]
+jobs:
+  shellcheck:
+    name: runner / shellcheck
+    runs-on: ubuntu-latest
+    steps:
+      - uses: actions/checkout@v2
+        with:
+          fetch-depth: 2
+      - name: shellcheck
+        uses: reviewdog/action-shellcheck@v1
+        with:
+          github_token: ${{ secrets.github_token }}
+
+          # Report findings on any changed lines (not just added).
+          filter_mode: diff_context
