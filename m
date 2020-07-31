From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ftfy: remove outdated comment about version 4 vs 5
Date: Fri, 31 Jul 2020 06:51:48 +0000
Message-ID: <94295.patch.dd19f2d851ca@nixpkgs.nixlore.dev>
In-Reply-To: <94295@nixpkgs.nixlore.dev>
References: <94295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94295/commits/dd19f2d851ca443229070dc7f9d931a17df983ca
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ftfy/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/ftfy/default.nix b/pkgs/development/python-modules/ftfy/default.nix
index 0f0dd3e76c4e..a781230a9193 100644
--- a/pkgs/development/python-modules/ftfy/default.nix
+++ b/pkgs/development/python-modules/ftfy/default.nix
@@ -10,13 +10,8 @@
 
 buildPythonPackage rec {
   pname = "ftfy";
-
   version = "5.8";
-  # ftfy v5 only supports python3. Since at the moment the only
-  # packages that use ftfy are spacy and textacy which both support
-  # python 2 and 3, they have pinned ftfy to the v4 branch.
-  # I propose to stick to v4 until another package requires v5.
-  # At that point we can make a ftfy_v4 package.
+
   disabled = !isPy3k;
 
   src = fetchPypi {
