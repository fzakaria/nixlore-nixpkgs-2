From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/workflows: Limit for PR 211832
Date: Fri, 20 Jan 2023 23:17:58 +0000
Message-ID: <211844.patch.5c9cd8e623a4@nixpkgs.nixlore.dev>
In-Reply-To: <211844@nixpkgs.nixlore.dev>
References: <211844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211844/commits/5c9cd8e623a47db0fafa760e594f203afab1a259
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/211832 broke the workflows for all
PR's temporarily because it runs into GitHub API limits. This change to
the workflow files just makes sure that the problematic workflows don't
run for that specific PR.
---
 .github/workflows/editorconfig.yml | 2 +-
 .github/workflows/labels.yml       | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
index 081bd6146af1..1e875f8dc990 100644
--- a/.github/workflows/editorconfig.yml
+++ b/.github/workflows/editorconfig.yml
@@ -11,7 +11,7 @@ on:
 jobs:
   tests:
     runs-on: ubuntu-latest
-    if: "github.repository_owner == 'NixOS' && !contains(github.event.pull_request.title, '[skip editorconfig]')"
+    if: "github.repository_owner == 'NixOS' && !contains(github.event.pull_request.title, '[skip editorconfig]') && github.event.number != 211832"
     steps:
     - name: Get list of changed files from PR
       env:
diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
index 5f949ddc56b1..30660362f470 100644
--- a/.github/workflows/labels.yml
+++ b/.github/workflows/labels.yml
@@ -16,7 +16,7 @@ permissions:
 jobs:
   labels:
     runs-on: ubuntu-latest
-    if: github.repository_owner == 'NixOS'
+    if: github.repository_owner == 'NixOS' && github.event.number != 211832
     steps:
     - uses: actions/labeler@v4
       with:
