From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] .github/workflows/rebase.yml: drop close/reopen hack and use non-default token
Date: Thu, 27 May 2021 00:16:49 +0000
Message-ID: <124560.patch.8636cb83642b@nixpkgs.nixlore.dev>
In-Reply-To: <124560@nixpkgs.nixlore.dev>
References: <124560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124560/commits/8636cb83642be8ca3468d681e399d86767474fcc
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- also allow rebasing PRs on the same branch.
---
 .github/workflows/rebase.yml | 60 +++++++++++++++++++-----------------
 1 file changed, 31 insertions(+), 29 deletions(-)

diff --git a/.github/workflows/rebase.yml b/.github/workflows/rebase.yml
index 88a56c462d3f..0068c19a5330 100644
--- a/.github/workflows/rebase.yml
+++ b/.github/workflows/rebase.yml
@@ -46,14 +46,6 @@ jobs:
           EOF
             exit 1
           fi
-          if [[ "$COMMENT_BRANCH" == "$CURRENT_BASE" ]]; then
-            cat <<EOF
-          Check that the branch from the comment isn't the current base branch:
-
-          $(message)
-          EOF
-            exit 1
-          fi
           if [[ "$COMMENT_BRANCH" == "$PR_BRANCH" ]]; then
             cat <<EOF
           Check that the branch from the comment isn't the current branch:
@@ -78,41 +70,51 @@ jobs:
           EOF
             exit 1
           fi
+      - uses: peter-evans/create-or-update-comment@v1
+        with:
+          issue-number: ${{ github.event.client_payload.pull_request.number }}
+          token: ${{ secrets.ACTIONS_TOKEN }}
+          body: |
+            Rebasing pull request, this will take a few minutes.
+
+            The action will comment on the PR when the rebase is complete (or failed).
       - uses: actions/checkout@v2
         with:
           fetch-depth: 0
+          token: ${{ secrets.ACTIONS_TOKEN }}
       - name: rebase pull request
         env:
-          GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
+          GITHUB_TOKEN: ${{ secrets.ACTIONS_TOKEN }}
         run: |
-          git config --global user.email "41898282+github-actions[bot]@users.noreply.github.com"
-          git config --global user.name "github-actions[bot]"
+          git config --global user.email "actions.user@email.com"
+          git config --global user.name "actions.user"
           git fetch origin
           gh pr checkout "$PULL_REQUEST"
-          git rebase \
-            --onto="$(git merge-base origin/"$CURRENT_BASE" origin/"$COMMENT_BRANCH")" \
-            "HEAD~$COMMITS"
-          git push --force
-          curl \
-            -X POST \
-            -H "Accept: application/vnd.github.v3+json" \
-            -H "Authorization: token $GITHUB_TOKEN" \
-            -d "{ \"base\": \"$COMMENT_BRANCH\" }" \
-            "https://api.github.com/repos/${{ github.repository }}/pulls/$PULL_REQUEST"
-          curl \
-            -X PATCH \
-            -H "Accept: application/vnd.github.v3+json" \
-            -H "Authorization: token $GITHUB_TOKEN" \
-            -d '{ "state": "closed" }' \
-            "https://api.github.com/repos/${{ github.repository }}/pulls/$PULL_REQUEST"
+          if [[ "$COMMENT_BRANCH" == "CURRENT_BASE" ]]; then
+            git rebase origin/"$CURRENT_BASE"
+            git push --force
+          else
+            git rebase \
+              --onto="$(git merge-base origin/"$CURRENT_BASE" origin/"$COMMENT_BRANCH")" \
+              "HEAD~$COMMITS"
+            git push --force
+            curl \
+              -X POST \
+              -H "Accept: application/vnd.github.v3+json" \
+              -H "Authorization: token $GITHUB_TOKEN" \
+              -d "{ \"base\": \"$COMMENT_BRANCH\" }" \
+              "https://api.github.com/repos/${{ github.repository }}/pulls/$PULL_REQUEST"
+          fi
       - uses: peter-evans/create-or-update-comment@v1
         with:
           issue-number: ${{ github.event.client_payload.pull_request.number }}
+          token: ${{ secrets.ACTIONS_TOKEN }}
           body: |
-            Rebased, please reopen the pull request to restart CI
+            Rebased pull request.
       - uses: peter-evans/create-or-update-comment@v1
         if: failure()
         with:
           issue-number: ${{ github.event.client_payload.pull_request.number }}
+          token: ${{ secrets.ACTIONS_TOKEN }}
           body: |
-            [Failed to rebase](https://github.com/${{ github.repository }}/actions/runs/${{ github.run_id }})
+            [Failed to rebase.](https://github.com/${{ github.repository }}/actions/runs/${{ github.run_id }})
