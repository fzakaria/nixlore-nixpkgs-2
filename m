From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] github-action/ofborg: only run in main repo
Date: Tue, 28 Jul 2020 13:51:02 +0000
Message-ID: <94079.patch.88c60d97fc10@nixpkgs.nixlore.dev>
In-Reply-To: <94079@nixpkgs.nixlore.dev>
References: <94079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94079/commits/88c60d97fc10feef054b2f06e73d2f97de712952
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/wait-ofborg.yml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.github/workflows/wait-ofborg.yml b/.github/workflows/wait-ofborg.yml
index b512c44a348f..3bfe5bc15a48 100644
--- a/.github/workflows/wait-ofborg.yml
+++ b/.github/workflows/wait-ofborg.yml
@@ -22,6 +22,8 @@ jobs:
         done
         echo "Timeout!"
         exit 1
+      # ofborg is not checking forks.
+      if: github.repository_owner == 'NixOS'
       env:
         GITHUB_TOKEN: ${{ github.token }}
         COMMIT: ${{ github.event.pull_request.head.sha }}
