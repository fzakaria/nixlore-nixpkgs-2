From: "ostylk" <ostylk@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mailpile: 1.0.0rc2 -> 1.0.0rc6
Date: Tue, 24 Aug 2021 10:48:06 +0000
Message-ID: <135543.patch.975eac983381@nixpkgs.nixlore.dev>
In-Reply-To: <135543@nixpkgs.nixlore.dev>
References: <135543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135543/commits/975eac983381e8400d4dcf25f9775589a42d269f
X-GitHub-Login: ostylk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Mailpile to the most recent GitHub release.
Added fasteners-python2 to python2-packages.

The current `fasteners` python package in pulls in
a dependency on Django which is incompatible with
python2. So I needed to downgrade the `fasteners`
to a version which does not have Django as a dependency.
---
 .../mailreaders/mailpile/default.nix          | 15 +++++---
 .../python-modules/fasteners/2.nix            | 38 +++++++++++++++++++
 pkgs/top-level/python2-packages.nix           |  2 +
 3 files changed, 49 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/python-modules/fasteners/2.nix

diff --git a/pkgs/applications/networking/mailreaders/mailpile/default.nix b/pkgs/applications/networking/mailreaders/mailpile/default.nix
index cab43750a56e..78d0c0c37225 100644
--- a/pkgs/applications/networking/mailreaders/mailpile/default.nix
+++ b/pkgs/applications/networking/mailreaders/mailpile/default.nix
@@ -1,14 +1,14 @@
-{ lib, fetchFromGitHub, python2Packages, gnupg1orig, openssl, git }:
+{ lib, fetchFromGitHub, python2Packages, gnupg, openssl, git, tor }:
 
 python2Packages.buildPythonApplication rec {
   pname = "mailpile";
-  version = "1.0.0rc2";
+  version = "1.0.0rc6";
 
   src = fetchFromGitHub {
     owner = "mailpile";
     repo = "Mailpile";
     rev = version;
-    sha256 = "1z5psh00fjr8gnl4yjcl4m9ywfj24y1ffa2rfb5q8hq4ksjblbdj";
+    sha256 = "gZqVDvOhVYBEMVPwzTzCWFW8DSrwq0W6cfKV3kgi8o4=";
   };
 
   postPatch = ''
@@ -22,17 +22,20 @@ python2Packages.buildPythonApplication rec {
     appdirs
     cryptography
     fasteners
-    gnupg1orig
     jinja2
     pgpdump
     pillow
-    python2Packages.lxml
+    lxml
     spambayes
+    stem
+    imgsize
+    icalendar
+    pysocks
   ];
 
   postInstall = ''
     wrapProgram $out/bin/mailpile \
-      --prefix PATH ":" "${lib.makeBinPath [ gnupg1orig openssl ]}" \
+      --prefix PATH ":" "${lib.makeBinPath [ gnupg openssl tor ]}" \
       --set-default MAILPILE_SHARED "$out/share/mailpile"
   '';
 
diff --git a/pkgs/development/python-modules/fasteners/2.nix b/pkgs/development/python-modules/fasteners/2.nix
new file mode 100644
index 000000000000..e55f89f05906
--- /dev/null
+++ b/pkgs/development/python-modules/fasteners/2.nix
@@ -0,0 +1,38 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, six
+, monotonic
+, testtools
+, nose
+, futures ? null
+}:
+
+buildPythonPackage rec {
+  pname = "fasteners";
+  version = "0.15";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "3a176da6b70df9bb88498e1a18a9e4a8579ed5b9141207762368a1017bf8f5ef";
+  };
+
+  propagatedBuildInputs = [
+    six
+    monotonic
+  ];
+
+  checkInputs = [
+    testtools nose futures
+  ];
+
+  checkPhase = ''
+    nosetests
+  '';
+
+  meta = with lib; {
+    description = "A python package that provides useful locks";
+    homepage = "https://github.com/harlowja/fasteners";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index caa44e5947e1..9113b0532fbc 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -96,6 +96,8 @@ with self; with super; {
 
   eventlib = callPackage ../development/python-modules/eventlib { };
 
+  fasteners = callPackage ../development/python-modules/fasteners/2.nix { };
+
   faulthandler = callPackage ../development/python-modules/faulthandler { };
 
   fdint = callPackage ../development/python-modules/fdint { };
