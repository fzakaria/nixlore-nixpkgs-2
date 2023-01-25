From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linkchecker: Fix disabledTestPaths on darwin
Date: Wed, 25 Jan 2023 15:44:48 +0000
Message-ID: <212633.patch.5946e103278c@nixpkgs.nixlore.dev>
In-Reply-To: <212633@nixpkgs.nixlore.dev>
References: <212633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212633/commits/5946e103278c691f56ed585f2218f1f99abf06d0
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tests/checker/test_noproxy.py` was removed in
https://github.com/linkchecker/linkchecker/commit/fe5a34c68f7a16443413898192eb1db25b10b506
https://github.com/linkchecker/linkchecker/pull/589
---
 pkgs/tools/networking/linkchecker/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/networking/linkchecker/default.nix b/pkgs/tools/networking/linkchecker/default.nix
index 3d245abf3765..c78c12c8fa77 100644
--- a/pkgs/tools/networking/linkchecker/default.nix
+++ b/pkgs/tools/networking/linkchecker/default.nix
@@ -51,7 +51,6 @@ python3.pkgs.buildPythonApplication rec {
   ] ++ lib.optionals stdenv.isDarwin [
     "tests/checker/test_content_allows_robots.py"
     "tests/checker/test_http*.py"
-    "tests/checker/test_noproxy.py"
     "tests/test_network.py"
   ];
 
