From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] pythonPackages.feedparser5: init at 5.2.1
Date: Sun, 25 Oct 2020 08:50:24 +0000
Message-ID: <101635.patch.084bee515809@nixpkgs.nixlore.dev>
In-Reply-To: <101635@nixpkgs.nixlore.dev>
References: <101635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101635/commits/084bee5158090fb6feedfb6b09e98a036e28ecdb
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fork of the existing feedparser package, branched since 6.x breaks
Python 2.x compatiblity.
---
 .../python-modules/feedparser/5.x.nix         | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/feedparser/5.x.nix

diff --git a/pkgs/development/python-modules/feedparser/5.x.nix b/pkgs/development/python-modules/feedparser/5.x.nix
new file mode 100644
index 000000000000..c36fd2b19437
--- /dev/null
+++ b/pkgs/development/python-modules/feedparser/5.x.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "feedparser";
+  version = "5.2.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1ycva69bqssalhqg45rbrfipz3l6hmycszy26k0351fhq990c0xx";
+  };
+
+  # lots of networking failures
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/kurtmckee/feedparser";
+    description = "Universal feed parser";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ domenkozar ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dc99b2233702..833d6192c976 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2032,6 +2032,7 @@ in {
   feedgenerator = callPackage ../development/python-modules/feedgenerator { inherit (pkgs) glibcLocales; };
 
   feedparser = callPackage ../development/python-modules/feedparser { };
+  feedparser5 = callPackage ../development/python-modules/feedparser/5.x.nix { };  # For Python 2.x compatibility.
 
   fenics = callPackage ../development/libraries/science/math/fenics {
     inherit (pkgs) pkg-config;
