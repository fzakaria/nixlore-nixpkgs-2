From: "Yevhen Shymotiuk" <yevhenshymotiuk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python37Packages.importlib-metadata: 1.7.0 -> 3.4.0
Date: Sun, 17 Jan 2021 12:21:02 +0000
Message-ID: <109624.patch.f138298bb605@nixpkgs.nixlore.dev>
In-Reply-To: <109624@nixpkgs.nixlore.dev>
References: <109624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109624/commits/f138298bb60523e8bd7275e264143f0cdae80b28
X-GitHub-Login: yshym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/importlib-metadata/default.nix          | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/importlib-metadata/default.nix b/pkgs/development/python-modules/importlib-metadata/default.nix
index edab68aa18a3..0f5c75f9b235 100644
--- a/pkgs/development/python-modules/importlib-metadata/default.nix
+++ b/pkgs/development/python-modules/importlib-metadata/default.nix
@@ -8,22 +8,23 @@
 , configparser
 , isPy3k
 , importlib-resources
+, typing-extensions
 , packaging
 }:
 
 buildPythonPackage rec {
   pname = "importlib-metadata";
-  version = "1.7.0";
+  version = "3.4.0";
 
   src = fetchPypi {
     pname = "importlib_metadata";
     inherit version;
-    sha256 = "10vz0ydrzspdhdbxrzwr9vhs693hzh4ff71lnqsifvdzvf66bfwh";
+    sha256 = "13gkxz2567iw2df8fg0li7sssqkzs16jx54m9villhd7fx2alpgs";
   };
 
   nativeBuildInputs = [ setuptools_scm ];
 
-  propagatedBuildInputs = [ zipp ]
+  propagatedBuildInputs = [ zipp typing-extensions ]
     ++ lib.optionals (!isPy3k) [ pathlib2 contextlib2 configparser ];
 
   doCheck = false; # Cyclic dependencies.
