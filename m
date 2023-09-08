From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.mypy: ignore broken test on i686
Date: Fri, 08 Sep 2023 12:22:06 +0000
Message-ID: <254021.patch.d9b1d8cfcf85@nixpkgs.nixlore.dev>
In-Reply-To: <254021@nixpkgs.nixlore.dev>
References: <254021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254021/commits/d9b1d8cfcf8555516ac732e9c8b10c4ed52ffee0
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests in question rely on specific floating point accuracy and break
on Hydra on i686-linux. The test disabling pattern is maybe overly
broad, but I couldn't find a better one to cover the three broken
checks.
---
 pkgs/development/python-modules/mypy/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
index 0528aeaec52b..90fafe527bd7 100644
--- a/pkgs/development/python-modules/mypy/default.nix
+++ b/pkgs/development/python-modules/mypy/default.nix
@@ -119,6 +119,9 @@ buildPythonPackage rec {
     "mypyc/test/test_commandline.py"
     # fails to find hatchling
     "mypy/test/testpep561.py"
+  ] ++ lib.optionals stdenv.hostPlatform.isi686 [
+    # https://github.com/python/mypy/issues/15221
+    "mypyc/test/test_run.py"
   ];
 
   meta = with lib; {
