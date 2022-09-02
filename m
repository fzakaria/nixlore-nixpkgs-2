From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] topydo: fix eval
Date: Fri, 02 Sep 2022 09:56:31 +0000
Message-ID: <189427.patch.b1e1cd9a611d@nixpkgs.nixlore.dev>
In-Reply-To: <189427@nixpkgs.nixlore.dev>
References: <189427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189427/commits/b1e1cd9a611d74975ec976414cb1f1da1f51500f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unitestCheckHook is only and already available from within
python3Packages. Expecting it in the function arguments cannot work.
---
 pkgs/applications/misc/topydo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/topydo/default.nix b/pkgs/applications/misc/topydo/default.nix
index e7ca1a935bbb..7667b4103d48 100644
--- a/pkgs/applications/misc/topydo/default.nix
+++ b/pkgs/applications/misc/topydo/default.nix
@@ -1,4 +1,4 @@
-{ lib, python3Packages, fetchFromGitHub, glibcLocales, unittestCheckHook }:
+{ lib, python3Packages, fetchFromGitHub, glibcLocales }:
 
 with python3Packages;
 
