From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] remove sleep
Date: Sat, 16 Oct 2021 13:16:42 +0000
Message-ID: <141876.patch.74789eaca387@nixpkgs.nixlore.dev>
In-Reply-To: <141876@nixpkgs.nixlore.dev>
References: <141876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141876/commits/74789eaca38751a8f0a55f20ed9a6d5e7414768c
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/fetch-kde-qt.sh | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/maintainers/scripts/fetch-kde-qt.sh b/maintainers/scripts/fetch-kde-qt.sh
index 07a505d598a5..11e2c062d4a5 100755
--- a/maintainers/scripts/fetch-kde-qt.sh
+++ b/maintainers/scripts/fetch-kde-qt.sh
@@ -19,10 +19,8 @@ pushd $tmp >/dev/null
 # patch WGET_ARGS from nixpkgs/pkgs/development/libraries/qt-6/6.2/fetch.sh etc
 [ "${WGET_ARGS[-1]}" = '*.tar.xz' ] && WGET_ARGS[-1]='*.tar.xz.mirrorlist'
 
-# debug
-echo "running wget in 5 seconds ..."
+echo 'fetching mirrorlist files ...'
 echo wget -nH -r -c --no-parent "${WGET_ARGS[@]}"
-sleep 5
 
 wget -nH -r -c --no-parent "${WGET_ARGS[@]}" >/dev/null
 
