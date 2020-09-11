From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.supervisor: drop glibc-2.31 patch
Date: Fri, 11 Sep 2020 00:37:10 +0000
Message-ID: <97724.patch.4607f02589cb@nixpkgs.nixlore.dev>
In-Reply-To: <97724@nixpkgs.nixlore.dev>
References: <97724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97724/commits/4607f02589cb891092a952f1a1aefb47d30ad6eb
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A fix was integrated into the 4.2.1 release.
---
 .../python-modules/supervisor/default.nix           |  7 -------
 .../python-modules/supervisor/glibc-2.31.patch      | 13 -------------
 2 files changed, 20 deletions(-)
 delete mode 100644 pkgs/development/python-modules/supervisor/glibc-2.31.patch

diff --git a/pkgs/development/python-modules/supervisor/default.nix b/pkgs/development/python-modules/supervisor/default.nix
index 280adcee2322..10c8f28e4463 100644
--- a/pkgs/development/python-modules/supervisor/default.nix
+++ b/pkgs/development/python-modules/supervisor/default.nix
@@ -14,13 +14,6 @@ buildPythonPackage rec {
     sha256 = "c479c875853e9c013d1fa73e529fd2165ff1ecaecc7e82810ba57e7362ae984d";
   };
 
-  patches = [
-    # SOMAXCONN limit of glibc-2.31 has been increased from 128 to 4096:
-    # * https://sourceware.org/git/?p=glibc.git;a=commit;h=96958e2700f5b4f4d1183a0606b2b9848a53ea44
-    # * https://github.com/Supervisor/supervisor/issues/1346
-    ./glibc-2.31.patch
-  ];
-
   # wants to write to /tmp/foo which is likely already owned by another
   # nixbld user on hydra
   doCheck = !stdenv.isDarwin;
diff --git a/pkgs/development/python-modules/supervisor/glibc-2.31.patch b/pkgs/development/python-modules/supervisor/glibc-2.31.patch
deleted file mode 100644
index b2d9564eea1f..000000000000
--- a/pkgs/development/python-modules/supervisor/glibc-2.31.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/supervisor/tests/base.py b/supervisor/tests/base.py
-index 643e609..8aa45e7 100644
---- a/supervisor/tests/base.py
-+++ b/supervisor/tests/base.py
-@@ -358,7 +358,7 @@ class DummySocketConfig:
-         return not self.__eq__(other)
- 
-     def get_backlog(self):
--        return 128
-+        return 4096
- 
-     def create_and_bind(self):
-         return DummySocket(self.fd)
