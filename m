From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] python2Packages.pytest-xdist: fix attribute name and alias
Date: Mon, 12 Apr 2021 18:28:41 +0000
Message-ID: <119253.patch.f81c4edcd6c6@nixpkgs.nixlore.dev>
In-Reply-To: <119253@nixpkgs.nixlore.dev>
References: <119253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119253/commits/f81c4edcd6c61239e20511ee8867af4b77b158cd
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix  | 4 ++--
 pkgs/top-level/python2-packages.nix | 5 +++--
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 76b379f86a08..e77f22d8b330 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6159,8 +6159,8 @@ in {
 
   pytest-watch = callPackage ../development/python-modules/pytest-watch { };
 
-  pytest-xdist = self.pytest_xdist; # added 2021-01-04
-  pytest_xdist = callPackage ../development/python-modules/pytest-xdist { };
+  pytest_xdist = self.pytest-xdist; # added 2021-01-04
+  pytest-xdist = callPackage ../development/python-modules/pytest-xdist { };
 
   pytest-xprocess = callPackage ../development/python-modules/pytest-xprocess { };
 
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index c72d5263af96..7fedf700d11e 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -456,14 +456,15 @@ with self; with super; {
 
   pytestrunner = callPackage ../development/python-modules/pytestrunner/2.nix { };
 
+  pytest_xdist = self.pytest-xdist; # added 2021-01-04
+  pytest-xdist = callPackage ../development/python-modules/pytest-xdist/1.nix { };
+
   python-otr = callPackage ../development/python-modules/python-otr { };
 
   python_statsd = callPackage ../development/python-modules/python_statsd { };
 
   python-sybase = callPackage ../development/python-modules/sybase { };
 
-  python_xdist = callPackage ../development/python-modules/pytest-xdist/1.nix { };
-
   python2-pythondialog = callPackage ../development/python-modules/python2-pythondialog { };
 
   pythonIRClib = callPackage ../development/python-modules/pythonirclib { };
