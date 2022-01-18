From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Experiment: CODENOTIFY
Date: Tue, 18 Jan 2022 00:58:13 +0000
Message-ID: <155440.patch.4b268b01931e@nixpkgs.nixlore.dev>
In-Reply-To: <155440@nixpkgs.nixlore.dev>
References: <155440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155440/commits/4b268b01931eb8c77e48f19f652ee925d4eff5ba
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/codeowners.yml | 22 ++++++++++++++++++++++
 CODENOTIFY                       |  1 +
 2 files changed, 23 insertions(+)
 create mode 100644 .github/workflows/codeowners.yml
 create mode 100644 CODENOTIFY

diff --git a/.github/workflows/codeowners.yml b/.github/workflows/codeowners.yml
new file mode 100644
index 000000000000..6f52a618e170
--- /dev/null
+++ b/.github/workflows/codeowners.yml
@@ -0,0 +1,22 @@
+name: Ping maintainers
+
+on:
+  pull_request_target:
+    types: [opened, synchronize, ready_for_review]
+  push:
+    types: [opened, synchronize, ready_for_review]
+
+jobs:
+  codenotify:
+    name: codenotify
+    runs-on: ubuntu-latest
+    # Don't notify people in forks os nixpkgs
+    if: github.repository_owner == 'NixOS'
+    steps:
+      - uses: actions/checkout@v2
+        with:
+          # Already include changes in the PR for pinging
+          ref: refs/pull/${{ github.event.pull_request.number }}/merge
+      - uses: sourcegraph/codenotify@v0.4
+        env:
+          GITHUB_TOKEN: ${{ secrets.CODENOTIFY_GITHUB_TOKEN }}
diff --git a/CODENOTIFY b/CODENOTIFY
new file mode 100644
index 000000000000..2701845d609b
--- /dev/null
+++ b/CODENOTIFY
@@ -0,0 +1 @@
+**	@mweinelt
