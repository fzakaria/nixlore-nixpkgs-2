From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/workflows/merge-staging.yml: merge master into haskell-updates
Date: Sun, 27 Jun 2021 15:25:14 +0000
Message-ID: <128326.patch.e943c3cf25c6@nixpkgs.nixlore.dev>
In-Reply-To: <128326@nixpkgs.nixlore.dev>
References: <128326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128326/commits/e943c3cf25c6a24ffd8f70b5faf24703e3c844e2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/merge-staging.yml | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/.github/workflows/merge-staging.yml b/.github/workflows/merge-staging.yml
index e499630a083b..5872b6743158 100644
--- a/.github/workflows/merge-staging.yml
+++ b/.github/workflows/merge-staging.yml
@@ -31,6 +31,15 @@ jobs:
           target_branch: staging
           github_token: ${{ secrets.GITHUB_TOKEN }}
 
+      - name: Merge master into haskell-updates
+        id: haskell_updates
+        uses: devmasx/merge-branch@v1.3.1
+        with:
+          type: now
+          from_branch: master
+          target_branch: haskell-updates
+          github_token: ${{ secrets.GITHUB_TOKEN }}
+
       - name: Comment on failure
         uses: peter-evans/create-or-update-comment@v1
         if: ${{ failure() }}
