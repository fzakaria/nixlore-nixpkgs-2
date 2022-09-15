From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.gevent: add setuptools dependency
Date: Thu, 15 Sep 2022 20:41:35 +0000
Message-ID: <191387.patch.10251697222e@nixpkgs.nixlore.dev>
In-Reply-To: <191387@nixpkgs.nixlore.dev>
References: <191387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191387/commits/10251697222eab21a0a7daecbdb51558d37af0ed
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gevent/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/gevent/default.nix b/pkgs/development/python-modules/gevent/default.nix
index e2b1e11278b7..28a089296481 100644
--- a/pkgs/development/python-modules/gevent/default.nix
+++ b/pkgs/development/python-modules/gevent/default.nix
@@ -5,6 +5,7 @@
 , python
 , libev
 , greenlet
+, setuptools
 , zope_event
 , zope_interface
 , pythonOlder
@@ -22,6 +23,10 @@ buildPythonPackage rec {
     hash = "sha256-9ItkV4w2e5H6eTv46qr0mVy5PIvEWGDkc7+GgHCtCU4=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   buildInputs = [
     libev
   ];
