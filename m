From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.unittest2: only return null
Date: Tue, 11 Jan 2022 20:57:48 +0000
Message-ID: <154650.patch.4f2829ff58d0@nixpkgs.nixlore.dev>
In-Reply-To: <154650@nixpkgs.nixlore.dev>
References: <154650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154650/commits/4f2829ff58d0418fd9178fafcec7ed554df7f270
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unittest2 has not been updated since 2015 and is no longer supported on
Python 3.10. `unittest2` is a compatability package between Python 2 and 3,
but it's relevance is dwinding as `python2Packages` is deprecated
---
 pkgs/top-level/python-packages.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 569c10d69094..11326ca8c053 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10026,7 +10026,13 @@ in {
 
   units = callPackage ../development/python-modules/units { };
 
-  unittest2 = callPackage ../development/python-modules/unittest2 { };
+  unittest2 = if pythonAtLeast "3.10" then
+      # unittest2 has not been updated since 2015 and is no longer supported on
+      # Python 3.10. `unittest2` is a compatability package between Python 2 and 3,
+      # but it's relevance is dwinding as `python2Packages` is deprecated.
+      null
+    else
+      callPackage ../development/python-modules/unittest2 { };
 
   unittest-data-provider = callPackage ../development/python-modules/unittest-data-provider { };
 
