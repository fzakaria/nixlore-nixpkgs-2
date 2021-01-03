From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: add rebase-staging.yml
Date: Sun, 03 Jan 2021 00:18:30 +0000
Message-ID: <107520.c753547717@nixpkgs.nixlore.dev>
In-Reply-To: <107520@nixpkgs.nixlore.dev>
References: <107520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107520#issuecomment-753547717
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 The action will now add a 👀 to the comment that initiated it.
____

The proper workaround for allowing actions to trigger other actions seems to be running the first action from another account/token so we would need to add one from somewhere to the repo secrets.

If we don't want to fuss with that (at least for now) we could do this:
```diff
diff --git a/.github/workflows/rebase-staging.yml b/.github/workflows/rebase-staging.yml
index 8214787778e..2758675b250 100644
--- a/.github/workflows/rebase-staging.yml
+++ b/.github/workflows/rebase-staging.yml
@@ -48,6 +48,17 @@ jobs:
             -H "Authorization: token $GITHUB_TOKEN" \
             -d '{ "base": "staging" }' \
             "https://api.github.com/repos/NixOS/nixpkgs/pulls/$PULL_REQUEST"
+          curl \
+            -X PATCH \
+            -H "Accept: application/vnd.github.v3+json" \
+            -H "Authorization: token $GITHUB_TOKEN" \
+            -d '{ "state": "closed" }' \
+            "https://api.github.com/repos/NixOS/nixpkgs/pulls/$PULL_REQUEST"
+      - uses: peter-evans/create-or-update-comment@v1
+        with:
+          issue-number: ${{ github.event.issue.number }}
+          body: |
+            Rebased, please reopen the pull request.
       - uses: peter-evans/create-or-update-comment@v1
         if: ${{ failure() }}
         with:
```
