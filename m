From: "Pablo Ovelleiro Corral" <github@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Create rebase-fork.yml
Date: Tue, 26 Oct 2021 13:53:32 +0000
Message-ID: <143018.patch.c08cb1d822c1@nixpkgs.nixlore.dev>
In-Reply-To: <143018@nixpkgs.nixlore.dev>
References: <143018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143018/commits/c08cb1d822c1eab8b26f030c5fa46e1d66be3870
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/rebase-fork.yml | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 .github/workflows/rebase-fork.yml

diff --git a/.github/workflows/rebase-fork.yml b/.github/workflows/rebase-fork.yml
new file mode 100644
index 000000000000..62f883b6a8ed
--- /dev/null
+++ b/.github/workflows/rebase-fork.yml
@@ -0,0 +1,22 @@
+name: Upgrade nixpkgs fork
+
+on:
+  repository_dispatch:
+  workflow_dispatch:
+  schedule:
+    - cron:  '51 2 * * 0'
+jobs:
+  rebase-branches:
+    runs-on: ubuntu-latest
+    steps:
+      - uses: actions/checkout@v2
+        with:
+          token: ${{ secrets.GITHUB_TOKEN }}
+          fetch-depth: 0 # otherwise, you will fail to push refs to dest repo
+      - name: Git rebase
+        run: |
+          git fetch https://github.com/NixOS/nixpkgs nixos-unstable:nixos-unstable
+          git config --global user.email "github@pablo.tools"
+          git config --global user.name "Pablo Ovelleiro Corral"
+          git rebase nixos-unstable
+          git push --force origin master
