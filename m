From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.elasticsearch: Revert updates >7.13.1
Date: Thu, 09 Sep 2021 10:50:06 +0000
Message-ID: <137174.patch.001598d43431@nixpkgs.nixlore.dev>
In-Reply-To: <137174@nixpkgs.nixlore.dev>
References: <137174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137174/commits/001598d43431dd79c235b4f65dfdc971e38030ac
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 7.14.0, the package was intentionally made incompatible with the
OSS version, see
https://github.com/elastic/elasticsearch-py/issues/1639 for more info.

This reverts commit dcd65ace3c6cbb48511ebc25de5df31cb8483b6a.
This reverts commit 81171e61ac152167344258192208591ec75dec42.
---
 .../development/python-modules/elasticsearch/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/elasticsearch/default.nix b/pkgs/development/python-modules/elasticsearch/default.nix
index 17cf944bf14b..442ac5904b2f 100644
--- a/pkgs/development/python-modules/elasticsearch/default.nix
+++ b/pkgs/development/python-modules/elasticsearch/default.nix
@@ -7,11 +7,16 @@
 
 buildPythonPackage (rec {
   pname = "elasticsearch";
-  version = "7.14.1";
+  # In 7.14.0, the package was intentionally made incompatible with
+  # the OSS version of elasticsearch - don't update past 7.13.x until
+  # there's a clear path forward. See
+  # https://github.com/elastic/elasticsearch-py/issues/1639 for more
+  # info.
+  version = "7.13.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "f928898fe06869516f2603f9a96a6f166c06888233806b31ac6568bac0266501";
+    sha256 = "d6bcca0b2e5665d08e6fe6fadc2d4d321affd76ce483603078fc9d3ccd2bc0f9";
   };
 
   # Check is disabled because running them destroy the content of the local cluster!
