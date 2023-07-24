From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.httpbin: fix failing tests with werkzeug 2.3.6
Date: Mon, 24 Jul 2023 05:26:00 +0000
Message-ID: <245145.patch.c17fc8220115@nixpkgs.nixlore.dev>
In-Reply-To: <245145@nixpkgs.nixlore.dev>
References: <245145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245145/commits/c17fc82201157b2f00e5520052ac8de30062f78c
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Watch out for PSF maintenance fork at https://github.com/psf/httpbin
---
 .../python-modules/httpbin/base-64-test.patch | 24 +++++++++++++++++++
 .../python-modules/httpbin/default.nix        |  7 ++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/httpbin/base-64-test.patch

diff --git a/pkgs/development/python-modules/httpbin/base-64-test.patch b/pkgs/development/python-modules/httpbin/base-64-test.patch
new file mode 100644
index 000000000000..a9ea0d106600
--- /dev/null
+++ b/pkgs/development/python-modules/httpbin/base-64-test.patch
@@ -0,0 +1,24 @@
+From 7facfd8ea1983a4dd8e759d11155e81a682c16a1 Mon Sep 17 00:00:00 2001
+From: Theodore Ni <3806110+tjni@users.noreply.github.com>
+Date: Tue, 8 Aug 2023 17:23:31 -0700
+Subject: [PATCH] Don't pass bytes into get() method in test
+
+---
+ test_httpbin.py | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/test_httpbin.py b/test_httpbin.py
+index 9bc90663..7e8e76a5 100755
+--- a/test_httpbin.py
++++ b/test_httpbin.py
+@@ -168,8 +168,8 @@ def test_anything(self):
+ 
+     def test_base64(self):
+         greeting = u'Здравствуй, мир!'
+-        b64_encoded = _string_to_base64(greeting)
+-        response = self.app.get(b'/base64/' + b64_encoded)
++        b64_encoded = _string_to_base64(greeting).decode('utf8')
++        response = self.app.get('/base64/' + b64_encoded)
+         content = response.data.decode('utf-8')
+         self.assertEqual(greeting, content)
+ 
diff --git a/pkgs/development/python-modules/httpbin/default.nix b/pkgs/development/python-modules/httpbin/default.nix
index 570b75eddc46..760212c74406 100644
--- a/pkgs/development/python-modules/httpbin/default.nix
+++ b/pkgs/development/python-modules/httpbin/default.nix
@@ -31,6 +31,13 @@ buildPythonPackage rec {
       url = "https://github.com/postmanlabs/httpbin/commit/5cc81ce87a3c447a127e4a1a707faf9f3b1c9b6b.patch";
       hash = "sha256-SbEWjiqayMFYrbgAPZtSsXqSyCDUz3z127XgcKOcrkE=";
     })
+    (fetchpatch {
+      # Fix auth incompatibility with Werkzeug 2.3.0+
+      url = "https://github.com/psf/httpbin/commit/b4e9808a628d1460346ec8790d810586f03bb4ba.patch";
+      hash = "sha256-rJdVQXMGrqphsiZqZrypt7Pe7FQgAgXcYELlsISAY/E=";
+    })
+    # Don't pass bytes into get() method in test
+    ./base-64-test.patch
   ];
 
   propagatedBuildInputs = [
