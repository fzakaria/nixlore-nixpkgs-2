From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lib/tests: remove experimental-features
Date: Sun, 11 Jun 2023 22:53:18 +0000
Message-ID: <237259.patch.4bdff8cbbb3f@nixpkgs.nixlore.dev>
In-Reply-To: <237259@nixpkgs.nixlore.dev>
References: <237259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237259/commits/4bdff8cbbb3ff52fc26cc74d1526617aac6ba22a
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that the lib is tested with Nix 2.3, this isn't needed any more and
causes warnings.
---
 lib/tests/release.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/lib/tests/release.nix b/lib/tests/release.nix
index 5bade7112f19..805f7a7e95d6 100644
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
