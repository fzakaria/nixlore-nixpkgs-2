From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lib/tests: remove experimental-features
Date: Tue, 27 Jun 2023 09:59:50 +0000
Message-ID: <240088.patch.d0b1f7728b49@nixpkgs.nixlore.dev>
In-Reply-To: <240088@nixpkgs.nixlore.dev>
References: <240088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240088/commits/d0b1f7728b49cc37bdfdc7eef7bc0b6a686a7cf1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that the lib is tested with Nix 2.3, this isn't needed any more and
causes warnings.

(cherry picked from commit 4bdff8cbbb3ff52fc26cc74d1526617aac6ba22a)
---
 lib/tests/release.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/lib/tests/release.nix b/lib/tests/release.nix
index c3bf58db241f..531986025083 100644
--- a/lib/tests/release.nix
+++ b/lib/tests/release.nix
@@ -38,9 +38,6 @@ let
       export PAGER=cat
       cacheDir=$TEST_ROOT/binary-cache
 
-      mkdir -p $NIX_CONF_DIR
-      echo "experimental-features = nix-command" >> $NIX_CONF_DIR/nix.conf
-
       nix-store --init
 
       cp -r ${../.} lib
