From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] .github/workflows/dispatch.yml: add `slash-command-dispatch`
Date: Thu, 27 May 2021 00:16:47 +0000
Message-ID: <124560.patch.b44201c30d19@nixpkgs.nixlore.dev>
In-Reply-To: <124560@nixpkgs.nixlore.dev>
References: <124560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124560/commits/b44201c30d197153e962fbd40b9ad5dca0205e2a
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/dispatch.yml | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)
 create mode 100644 .github/workflows/dispatch.yml

diff --git a/.github/workflows/dispatch.yml b/.github/workflows/dispatch.yml
new file mode 100644
index 000000000000..ba6ca66469e3
--- /dev/null
+++ b/.github/workflows/dispatch.yml
@@ -0,0 +1,20 @@
+name: dispatch
+
+on:
+  issue_comment:
+    types: [created]
+
+jobs:
+  dispatch:
+    runs-on: ubuntu-latest
+    if: github.repository_owner == 'NixOS'
+    steps:
+      - name: dispatch
+        uses: peter-evans/slash-command-dispatch@v2.1.3
+        with:
+          token: ${{ secrets.ACTIONS_TOKEN }}
+          reaction-token: ${{ secrets.ACTIONS_TOKEN }}
+          issue-type: pull-request
+          permission: write
+          commands: |
+            rebase
