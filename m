From: "Varun Sharma" <varunsh@stepsecurity.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci: Add GitHub token permissions for workflows
Date: Fri, 08 Jul 2022 17:56:11 +0000
Message-ID: <180751.patch.2c71278a2395@nixpkgs.nixlore.dev>
In-Reply-To: <180751@nixpkgs.nixlore.dev>
References: <180751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180751/commits/2c71278a2395d6d8c4e06d1ebe4de1ffdae727c7
X-GitHub-Login: varunsh-coder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Varun Sharma <varunsh@stepsecurity.io>
---
 .github/workflows/backport.yml           | 6 ++++++
 .github/workflows/basic-eval.yml         | 3 +++
 .github/workflows/direct-push.yml        | 5 +++++
 .github/workflows/pending-clear.yml      | 5 +++++
 .github/workflows/pending-set.yml        | 5 +++++
 .github/workflows/periodic-merge-24h.yml | 6 ++++++
 .github/workflows/periodic-merge-6h.yml  | 6 ++++++
 7 files changed, 36 insertions(+)

diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
index 4ee5adfaac1e..53066456f98d 100644
--- a/.github/workflows/backport.yml
+++ b/.github/workflows/backport.yml
@@ -8,8 +8,14 @@ on:
 # the GitHub repository. This means that it should not evaluate user input in a
 # way that allows code injection.
 
+permissions:
+  contents: read
+
 jobs:
   backport:
+    permissions:
+      contents: write  # for zeebe-io/backport-action to create branch
+      pull-requests: write  # for zeebe-io/backport-action to create PR to backport
     name: Backport Pull Request
     if: github.repository_owner == 'NixOS' && github.event.pull_request.merged == true && (github.event_name != 'labeled' || startsWith('backport', github.event.label.name))
     runs-on: ubuntu-latest
diff --git a/.github/workflows/basic-eval.yml b/.github/workflows/basic-eval.yml
index 9a196923cf4a..2d31392caf45 100644
--- a/.github/workflows/basic-eval.yml
+++ b/.github/workflows/basic-eval.yml
@@ -10,6 +10,9 @@ on:
   #   branches:
   #    - master
   #    - release-**
+permissions:
+  contents: read
+
 jobs:
   tests:
     runs-on: ubuntu-latest
diff --git a/.github/workflows/direct-push.yml b/.github/workflows/direct-push.yml
index 082a4806e619..167253ac6db6 100644
--- a/.github/workflows/direct-push.yml
+++ b/.github/workflows/direct-push.yml
@@ -4,8 +4,13 @@ on:
     branches:
      - master
      - release-**
+permissions:
+  contents: read
+
 jobs:
   build:
+    permissions:
+      contents: write  # for peter-evans/commit-comment to comment on commit
     runs-on: ubuntu-latest
     if: github.repository_owner == 'NixOS'
     env:
diff --git a/.github/workflows/pending-clear.yml b/.github/workflows/pending-clear.yml
index d06b1e2143f1..7e8960597e5c 100644
--- a/.github/workflows/pending-clear.yml
+++ b/.github/workflows/pending-clear.yml
@@ -4,8 +4,13 @@ on:
   check_suite:
     types: [ completed ]
 
+permissions:
+  contents: read
+
 jobs:
   action:
+    permissions:
+      statuses: write
     runs-on: ubuntu-latest
     steps:
     - name: clear pending status
diff --git a/.github/workflows/pending-set.yml b/.github/workflows/pending-set.yml
index b15e4847e67c..0dc3031d87c0 100644
--- a/.github/workflows/pending-set.yml
+++ b/.github/workflows/pending-set.yml
@@ -8,8 +8,13 @@ on:
 # the GitHub repository. This means that it should not evaluate user input in a
 # way that allows code injection.
 
+permissions:
+  contents: read
+
 jobs:
   action:
+    permissions:
+      statuses: write
     runs-on: ubuntu-latest
     steps:
     - name: set pending status
diff --git a/.github/workflows/periodic-merge-24h.yml b/.github/workflows/periodic-merge-24h.yml
index a6a5ff3af2b7..2eec69f65257 100644
--- a/.github/workflows/periodic-merge-24h.yml
+++ b/.github/workflows/periodic-merge-24h.yml
@@ -14,8 +14,14 @@ on:
     # Merge every 24 hours
     - cron:  '0 0 * * *'
 
+permissions:
+  contents: read
+
 jobs:
   periodic-merge:
+    permissions:
+      contents: write  # for devmasx/merge-branch to merge branches
+      issues: write  # for peter-evans/create-or-update-comment to create or update comment
     if: github.repository_owner == 'NixOS'
     runs-on: ubuntu-latest
     strategy:
diff --git a/.github/workflows/periodic-merge-6h.yml b/.github/workflows/periodic-merge-6h.yml
index 5588d216ea03..bcc9f4883588 100644
--- a/.github/workflows/periodic-merge-6h.yml
+++ b/.github/workflows/periodic-merge-6h.yml
@@ -14,8 +14,14 @@ on:
     # Merge every 6 hours
     - cron:  '0 */6 * * *'
 
+permissions:
+  contents: read
+
 jobs:
   periodic-merge:
+    permissions:
+      contents: write  # for devmasx/merge-branch to merge branches
+      issues: write  # for peter-evans/create-or-update-comment to create or update comment
     if: github.repository_owner == 'NixOS'
     runs-on: ubuntu-latest
     strategy:
