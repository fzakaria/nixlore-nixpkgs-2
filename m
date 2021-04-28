From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] add backport action
Date: Wed, 28 Apr 2021 13:59:43 +0000
Message-ID: <121029.patch.2d10819d3c2a@nixpkgs.nixlore.dev>
In-Reply-To: <121029@nixpkgs.nixlore.dev>
References: <121029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121029/commits/2d10819d3c2a8f00bcbc79976fe27526a49640a0
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/backport.yml | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 .github/workflows/backport.yml

diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
new file mode 100644
index 000000000000..8db7a68cf3e3
--- /dev/null
+++ b/.github/workflows/backport.yml
@@ -0,0 +1,19 @@
+name: Backport
+on:
+  pull_request_target:
+    types: [opened, closed, labeled, unlabeled, synchronize]
+
+jobs:
+  backport:
+    name: Backport Action
+    runs-on: ubuntu-latest
+    steps:
+      - name: Backport
+        uses: sqren/backport-github-action@v1.0.40
+        with:
+          access_token: ${{ secrets.GITHUB_TOKEN }}
+
+          # Required
+          # Backport PR by adding a label
+          # Example: PRs labeled with "backport-to-staging" will be backported to "staging"
+          backport_label_pattern: '^backport-(.*)$'
