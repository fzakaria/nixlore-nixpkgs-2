From: "Holger Peters" <holger.peters@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hg-git: 0.8.2 -> 0.9.0
Date: Tue, 26 Jan 2021 06:53:17 +0000
Message-ID: <110832.patch.75e8251118a9@nixpkgs.nixlore.dev>
In-Reply-To: <110832@nixpkgs.nixlore.dev>
References: <110832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110832/commits/75e8251118a9d8325116ec08c23927b3e6ef5e61
X-GitHub-Login: HolgerPeters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hg-git/default.nix         | 27 +++++++------------
 1 file changed, 10 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/hg-git/default.nix b/pkgs/development/python-modules/hg-git/default.nix
index 1d8e1ec1e29f..9355793da625 100644
--- a/pkgs/development/python-modules/hg-git/default.nix
+++ b/pkgs/development/python-modules/hg-git/default.nix
@@ -2,35 +2,28 @@
 , buildPythonPackage
 , fetchPypi
 , dulwich
-, isPy3k
-, fetchpatch
+, brotli
 }:
 
 buildPythonPackage rec {
   pname = "hg-git";
-  version = "0.8.12";
-  disabled = isPy3k;
+  version = "0.9.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "13hbm0ki6s88r6p65ibvrbxnskinzdz0m9gsshb8s571p91ymfjn";
+    sha256 = "0wbnhvn0c9w1hg0ykkqh7vqzr48sfgh33na6j08fqir86a6bvb3p";
   };
 
-  propagatedBuildInputs = [ dulwich ];
+  propagatedBuildInputs = [ dulwich brotli ];
 
-  # Needs patch to work with Mercurial 4.8
-  # https://bitbucket.org/durin42/hg-git/issues/264/unexpected-keyword-argument-createopts-hg
-  patches =
-    fetchpatch {
-      url = "https://bitbucket.org/rsalmaso/hg-git/commits/a778506fd4be0bf1afa75755f6ee9260fa234a0f/raw";
-      sha256 = "12r4qzbc5xcqwv0kvf8g4wjji7n45421zkbf6i75vyi4nl6n4j15";
-    };
+  # circular dependency, tests need mercurial to be installed, but hg-git is a
+  # dependency of nixpkgs' mercurial package.
+  doCheck = false;
 
   meta = with lib; {
     description = "Push and pull from a Git server using Mercurial";
-    homepage = "http://hg-git.github.com/";
-    maintainers = with maintainers; [ koral ];
-    license = licenses.gpl2;
+    homepage = "https://hg-git.github.io";
+    maintainers = with maintainers; [ koral holgerpeters ];
+    license = licenses.gpl2Only;
   };
-
 }
