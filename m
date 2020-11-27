From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] GH Action: merge staging(-next): comment on failure
Date: Fri, 27 Nov 2020 14:49:18 +0000
Message-ID: <105153.patch.318f9290475f@nixpkgs.nixlore.dev>
In-Reply-To: <105153@nixpkgs.nixlore.dev>
References: <105153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105153/commits/318f9290475f7fd295a7b6b1df0be907e24b63f9
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comment on the designated issue in case of a failure.

Whoever wants to help out resolving merge conflicts can simply follow
this issue.
---
 .github/workflows/merge-staging.yml | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/.github/workflows/merge-staging.yml b/.github/workflows/merge-staging.yml
index a3dd1911370f..c76c66713cfb 100644
--- a/.github/workflows/merge-staging.yml
+++ b/.github/workflows/merge-staging.yml
@@ -28,3 +28,12 @@ jobs:
           from_branch: staging-next
           target_branch: staging
           github_token: ${{ secrets.GITHUB_TOKEN }}
+
+      - name: Comment on failure
+        uses: peter-evans/create-or-update-comment@v1
+        if: ${{ failure() }}
+        with:
+          issue-number: 105153
+          body: |
+            An automatic merge [failed](https://github.com/NixOS/nixpkgs/actions/runs/${{ github.run_id }}).
+
