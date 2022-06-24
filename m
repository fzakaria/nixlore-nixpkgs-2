From: "Ryan Rix" <ryan@whatthefuck.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] init python3Packages.pnoise @ 0.2.0
Date: Fri, 24 Jun 2022 23:39:25 +0000
Message-ID: <178901.patch.dbb8d3abf36a@nixpkgs.nixlore.dev>
In-Reply-To: <178901@nixpkgs.nixlore.dev>
References: <178901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178901/commits/dbb8d3abf36a20c5fbdcf6e9bf6b39f2b77cd11e
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pnoise/default.nix         | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/pnoise/default.nix

diff --git a/pkgs/development/python-modules/pnoise/default.nix b/pkgs/development/python-modules/pnoise/default.nix
new file mode 100644
index 000000000000..93f6d9e7b11c
--- /dev/null
+++ b/pkgs/development/python-modules/pnoise/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, numpy
+}:
+
+buildPythonPackage rec {
+  version =  "0.2.0";
+  src = fetchFromGitHub {
+    owner = "plottertools";
+    repo = "pnoise";
+    rev = version;
+    sha256 = "sha256-JwWzLvgCNSLRs/ToZNFH6fN6VLEsQTmsgxxkugwjA9k=";
+  };
+
+  pname = "pnoise";
+
+  propagatedBuildInputs = [ numpy ];
+
+  meta = with lib; {
+    description = "pnoise is a pure-Python, Numpy-based, vectorized port of Processing's noise() function.";
+    homepage = "https://github.com/plottertools/pnoise/";
+    platforms = platforms.unix;
+    maintainers = with maintainers; [rrix];
+    license = with licenses; [ lgpl21 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9ffa21b26996..d9fbaa2df4b1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6751,6 +6751,8 @@ in {
 
   Pmw = callPackage ../development/python-modules/Pmw { };
 
+  pnoise = callPackage ../development/python-modules/pnoise { };
+
   pocket = callPackage ../development/python-modules/pocket { };
 
   podcastparser = callPackage ../development/python-modules/podcastparser { };
