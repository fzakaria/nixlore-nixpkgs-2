From: "Silvan Mosberger" <github@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] Update backport.yml
Date: Fri, 20 Jan 2023 21:44:49 +0000
Message-ID: <211832.patch.fd7080ee2363@nixpkgs.nixlore.dev>
In-Reply-To: <211832@nixpkgs.nixlore.dev>
References: <211832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211832/commits/fd7080ee23633f174a524aca7d79c54979b9e3b8
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/backport.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
index f402376ebfb0..bd9f72cbf3f3 100644
--- a/.github/workflows/backport.yml
+++ b/.github/workflows/backport.yml
@@ -17,7 +17,7 @@ jobs:
       contents: write # for korthout/backport-action to create branch
       pull-requests: write # for korthout/backport-action to create PR to backport
     name: Backport Pull Request
-    if: github.repository_owner == 'NixOS' && github.event.pull_request.merged == true && (github.event_name != 'labeled' || startsWith('backport', github.event.label.name))
+    if: github.event.pull_request.merged == true && (github.event_name != 'labeled' || startsWith('backport', github.event.label.name))
     runs-on: ubuntu-latest
     steps:
       - uses: actions/checkout@v3
