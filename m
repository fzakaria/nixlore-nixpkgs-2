From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exiv2: drop a test on darwin, really now
Date: Sun, 09 Oct 2022 17:05:36 +0000
Message-ID: <195257.patch.9af2cdce10f5@nixpkgs.nixlore.dev>
In-Reply-To: <195257@nixpkgs.nixlore.dev>
References: <195257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195257/commits/9af2cdce10f52a9faa164d7a8469c2678b7077f6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did this wrong in 9927b2f2c3d.  `-f` invites typos.

(cherry picked from commit 6471cff5ddc7d85ee037f5ee8f0590325141a1db)
---
 pkgs/development/libraries/exiv2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/exiv2/default.nix b/pkgs/development/libraries/exiv2/default.nix
index bef9ee78e77a..f7ea49a1dca1 100644
--- a/pkgs/development/libraries/exiv2/default.nix
+++ b/pkgs/development/libraries/exiv2/default.nix
@@ -83,7 +83,7 @@ stdenv.mkDerivation rec {
       rm -f ../tests/bugfixes/redmine/test_issue_662.py
       rm -f ../tests/bugfixes/github/test_issue_1046.py
 
-      rm -f ../tests/bugfixes/github/test_issue_683.py
+      rm ../tests/bugfixes/redmine/test_issue_683.py
 
       # disable tests that requires loopback networking
       substituteInPlace  ../tests/bash_tests/testcases.py \
