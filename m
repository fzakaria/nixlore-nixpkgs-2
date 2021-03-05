From: =?utf-8?q?Vojt=C4=9Bch_K=C3=A1n=C4=9B?= <vojtech.kane@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] pythonPackages.matrix-nio: 0.15.2 -> 0.17.0
Date: Fri, 05 Mar 2021 13:59:10 +0000
Message-ID: <115189.patch.7c887b79f7a6@nixpkgs.nixlore.dev>
In-Reply-To: <115189@nixpkgs.nixlore.dev>
References: <115189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115189/commits/7c887b79f7a6b2e46bf210deb2cd80eebe91849b
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: @symphorien
---
 .../python-modules/matrix-nio/default.nix     | 12 +++++--
 .../matrix-nio/update-dependencies.patch      | 36 +++++++++++++++++++
 2 files changed, 46 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/matrix-nio/update-dependencies.patch

diff --git a/pkgs/development/python-modules/matrix-nio/default.nix b/pkgs/development/python-modules/matrix-nio/default.nix
index 69774b58eb69..c177a5541b42 100644
--- a/pkgs/development/python-modules/matrix-nio/default.nix
+++ b/pkgs/development/python-modules/matrix-nio/default.nix
@@ -5,6 +5,7 @@
 , attrs
 , future
 , aiohttp
+, aiohttp-socks
 , aiofiles
 , h11
 , h2
@@ -16,28 +17,35 @@
 , peewee
 , cachetools
 , atomicwrites
+, poetry-core
 }:
 
 buildPythonPackage rec {
   pname = "matrix-nio";
-  version = "0.15.2";
+  version = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "poljar";
     repo = "matrix-nio";
     rev = version;
-    sha256 = "190xw3cvk4amr9pl8ip2i7k3xdjd0231kn2zl6chny5axx22p1dv";
+    sha256 = "sha256:0fdcbkrki5ni8aaq9xbrmpj1n7hf9z1vvi1b6jkzl55ahc0n50ki";
   };
 
+  format = "pyproject";
+
   nativeBuildInputs = [
     git
+    poetry-core
   ];
 
+  patches = [ ./update-dependencies.patch ];
+
   propagatedBuildInputs = [
     attrs
     future
     aiohttp
     aiofiles
+    aiohttp-socks
     h11
     h2
     Logbook
diff --git a/pkgs/development/python-modules/matrix-nio/update-dependencies.patch b/pkgs/development/python-modules/matrix-nio/update-dependencies.patch
new file mode 100644
index 000000000000..5bbcd38b4039
--- /dev/null
+++ b/pkgs/development/python-modules/matrix-nio/update-dependencies.patch
@@ -0,0 +1,36 @@
+diff --git a/pyproject.toml b/pyproject.toml
+index 8ec763b..381740b 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -19,10 +19,10 @@ packages = [
+ python = "^3.6"
+ future = "^0.18.2"
+ aiohttp = "^3.6.2"
+-aiofiles = "^0.4.0"
++aiofiles = "^0.6.0"
+ dataclasses = { version = "^0.7", python = ">= 3.6, <3.7" }
+-h11 = "^0.9.0"
+-h2 = "^3.2.0"
++h11 = "*"
++h2 = "^4.0.0"
+ logbook = "^1.5.3"
+ jsonschema = "^3.2.0"
+ unpaddedbase64 = "^1.1.0"
+@@ -31,7 +31,7 @@ python-olm = { version = "^3.1.3", optional = true }
+ peewee = { version = "^3.13.2", optional = true }
+ cachetools = { version = "^4.0.0", optional = true }
+ atomicwrites = { version = "^1.3.0", optional = true }
+-aiohttp-socks = "^0.5.5"
++aiohttp-socks = "^0.6.0"
+ 
+ [tool.poetry.extras]
+ e2e = ["python-olm", "peewee", "cachetools", "atomicwrites"]
+@@ -42,7 +42,7 @@ pytest-isort = "^0.3.1"
+ pytest-cov = "^2.8.1"
+ hyperframe = "^5.2.0"
+ hypothesis = "^5.8.0"
+-hpack = "^3.0.0"
++hpack = "^4.0.0"
+ faker = "^4.0.2"
+ mypy = "^0.770"
+ pytest-aiohttp = "^0.3.0"
