From: "Victor Engmark" <vengmark@linz.govt.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] maintainers/scripts: Add strict error checking pragmas
Date: Thu, 25 Nov 2021 22:34:07 +0000
Message-ID: <147424.patch.8f9f02e2c7d4@nixpkgs.nixlore.dev>
In-Reply-To: <147424@nixpkgs.nixlore.dev>
References: <147424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147424/commits/8f9f02e2c7d4b8495a31da013025c89623dd6a39
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should detect any errors earlier.
---
 maintainers/scripts/check-maintainer-github-handles.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/maintainers/scripts/check-maintainer-github-handles.sh b/maintainers/scripts/check-maintainer-github-handles.sh
index df9ed233a1be..bf3dc5905ebc 100755
--- a/maintainers/scripts/check-maintainer-github-handles.sh
+++ b/maintainers/scripts/check-maintainer-github-handles.sh
@@ -4,7 +4,8 @@
 # Example how to work with the `lib.maintainers` attrset.
 # Can be used to check whether all user handles are still valid.
 
-set -e
+set -o errexit -o noclobber -o nounset -o pipefail
+shopt -s failglob inherit_errexit
 
 # nixpkgs='<nixpkgs>'
 # if [ -n "$1" ]; then
