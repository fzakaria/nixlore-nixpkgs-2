From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labels: only add labels
Date: Thu, 17 Mar 2022 00:03:48 +0000
Message-ID: <164517.patch.67af1f7ca4fc@nixpkgs.nixlore.dev>
In-Reply-To: <164517@nixpkgs.nixlore.dev>
References: <164517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164517/commits/67af1f7ca4fc3323cf0e1a420d0c4a3468319b22
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/labels.yml | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
index c464f8bf58a9..7b4dbcd369c9 100644
--- a/.github/workflows/labels.yml
+++ b/.github/workflows/labels.yml
@@ -16,4 +16,8 @@ jobs:
     - uses: actions/labeler@v4
       with:
         repo-token: ${{ secrets.GITHUB_TOKEN }}
-        sync-labels: true
+        # By setting this to the empty string, it appears that we can allow only
+        # adding labels and not removing them (useful for allowing both this and
+        # the ofborg title-based tagging to work together)
+        # https://github.com/actions/labeler/issues/112#issuecomment-1000491676
+        sync-labels: ''
