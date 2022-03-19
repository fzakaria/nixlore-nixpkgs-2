From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci: add warning to actions with writeable GITHUB_TOKEN
Date: Sat, 19 Mar 2022 18:44:09 +0000
Message-ID: <164880.patch.92a720cbacbd@nixpkgs.nixlore.dev>
In-Reply-To: <164880@nixpkgs.nixlore.dev>
References: <164880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164880/commits/92a720cbacbdbbdf4be68eb1d0c2f2b83b226406
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: ckie <25263210+ckiee@users.noreply.github.com>
---
 .github/workflows/backport.yml    | 6 ++++++
 .github/workflows/labels.yml      | 5 +++++
 .github/workflows/pending-set.yml | 5 +++++
 3 files changed, 16 insertions(+)

diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
index bcb164a04eef..4ee5adfaac1e 100644
--- a/.github/workflows/backport.yml
+++ b/.github/workflows/backport.yml
@@ -2,6 +2,12 @@ name: Backport
 on:
   pull_request_target:
     types: [closed, labeled]
+
+# WARNING:
+# When extending this action, be aware that $GITHUB_TOKEN allows write access to
+# the GitHub repository. This means that it should not evaluate user input in a
+# way that allows code injection.
+
 jobs:
   backport:
     name: Backport Pull Request
diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
index c464f8bf58a9..5f949ddc56b1 100644
--- a/.github/workflows/labels.yml
+++ b/.github/workflows/labels.yml
@@ -4,6 +4,11 @@ on:
   pull_request_target:
     types: [edited, opened, synchronize, reopened]
 
+# WARNING:
+# When extending this action, be aware that $GITHUB_TOKEN allows some write
+# access to the GitHub API. This means that it should not evaluate user input in
+# a way that allows code injection.
+
 permissions:
   contents: read
   pull-requests: write
diff --git a/.github/workflows/pending-set.yml b/.github/workflows/pending-set.yml
index 944d1deefb9f..b15e4847e67c 100644
--- a/.github/workflows/pending-set.yml
+++ b/.github/workflows/pending-set.yml
@@ -3,6 +3,11 @@ name: "set pending status"
 on:
   pull_request_target:
 
+# WARNING:
+# When extending this action, be aware that $GITHUB_TOKEN allows write access to
+# the GitHub repository. This means that it should not evaluate user input in a
+# way that allows code injection.
+
 jobs:
   action:
     runs-on: ubuntu-latest
