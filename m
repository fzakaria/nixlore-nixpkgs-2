From: =?utf-8?q?Fr=C3=A9d=C3=A9ric_Tobias_Christ?= <dev@ntr.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Revert "python3Packages.mautrix: 0.19.16 -> 0.20.0"
Date: Sun, 02 Jul 2023 15:57:01 +0000
Message-ID: <241134.patch.339379873ce7@nixpkgs.nixlore.dev>
In-Reply-To: <241134@nixpkgs.nixlore.dev>
References: <241134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241134/commits/339379873ce7107a3ea7b483a3329fed1accc17a
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 4df93f374d8372bd1af11a8967e8ac20c4a3b99b.
Updating mautrix would break dependencies.
---
 pkgs/development/python-modules/mautrix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mautrix/default.nix b/pkgs/development/python-modules/mautrix/default.nix
index 74a44ad69287..b97730fbd4d1 100644
--- a/pkgs/development/python-modules/mautrix/default.nix
+++ b/pkgs/development/python-modules/mautrix/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "mautrix";
-  version = "0.20.0";
+  version = "0.19.16";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     owner = "mautrix";
     repo = "python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-op28CGpJBcCBiy0WXboaf4JeNRIMX6653QkAV6XW/yI=";
+    hash = "sha256-aZlc4+J5Q+N9qEzGUMhsYguPdUy+E5I06wrjVyqvVDk=";
   };
 
   propagatedBuildInputs = [
