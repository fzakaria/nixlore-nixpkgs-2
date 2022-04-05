From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] .github/workflows/check-commits.yml: check for the existence of fixup commits
Date: Tue, 05 Apr 2022 09:07:58 +0000
Message-ID: <167312.patch.7cd02a0938e2@nixpkgs.nixlore.dev>
In-Reply-To: <167312@nixpkgs.nixlore.dev>
References: <167312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167312/commits/7cd02a0938e281197354e2a0a57640194c89ee5e
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oftentimes people forget to either fixup the fixup! commits or forget to
squash merge

this should prevent that from happening
---
 .github/workflows/check-commits.yml | 33 +++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 .github/workflows/check-commits.yml

diff --git a/.github/workflows/check-commits.yml b/.github/workflows/check-commits.yml
new file mode 100644
index 000000000000..b94e25cc80b2
--- /dev/null
+++ b/.github/workflows/check-commits.yml
@@ -0,0 +1,33 @@
+name: "Checking commits"
+
+permissions: read-all
+
+on:
+  # avoids approving first time contributors
+  pull_request_target:
+    branches-ignore:
+      - 'release-**'
+
+jobs:
+  check-fixup-commits:
+    runs-on: ubuntu-latest
+    if: "github.repository_owner == 'NixOS'"
+    steps:
+    - name: Get list of commit messages from PR
+      env:
+        GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
+      run: |
+        gh api \
+          repos/NixOS/nixpkgs/pulls/${{github.event.number}}/commits --paginate \
+          | jq '.[] | .commit.message' > $HOME/commit_messages
+    - name: print list of commit messages
+      run: |
+        cat "$HOME/commit_messages"
+    - name: check if commit messages contain fixup!
+      run: |
+        # --null-data to treat the whole file as one line, so one match means it exists with 1
+        cat "$HOME/commit_messages" \
+          | grep --ignore-case --invert-match --null-data "fixup!"
+    - if: ${{ failure() }}
+      run: |
+        echo "::warning :: Remember to either fixup the fixup! commits or do a squash merge."
