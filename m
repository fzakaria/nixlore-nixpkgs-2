From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/editorconfig.yml: Don't use GitHub API for PR diff.
Date: Thu, 02 Dec 2021 06:36:45 +0000
Message-ID: <147625.c984335090@nixpkgs.nixlore.dev>
In-Reply-To: <147625@nixpkgs.nixlore.dev>
References: <147625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147625#issuecomment-984335090
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this will likely be the easiest option:

```diff
diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
index 01a6d736c13..f7c96a7dd20 100644
--- a/.github/workflows/editorconfig.yml
+++ b/.github/workflows/editorconfig.yml
@@ -11,7 +11,7 @@ on:
 jobs:
   tests:
     runs-on: ubuntu-latest
-    if: github.repository_owner == 'NixOS'
+    if: "github.repository_owner == 'NixOS' && !contains(github.event.pull_request.title, '[skip editorconfig]')"
     steps:
     - name: Get list of changed files from PR
       env:
```

Checking commit messages becomes complicated when there is more than one commit unless we require that the `skip` be set in e.g. the HEAD commit.

Also for git history it may be better to avoid cluttering commit messages with CI directives?
