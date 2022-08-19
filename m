From: "Alex Wied" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.uamqp: fix build on Darwin
Date: Fri, 19 Aug 2022 17:31:36 +0000
Message-ID: <187475.patch.58c4d8ad86e1@nixpkgs.nixlore.dev>
In-Reply-To: <187475@nixpkgs.nixlore.dev>
References: <187475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187475/commits/58c4d8ad86e1cffe18acdbb2091aeaaf1a30199b
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uamqp/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/uamqp/default.nix b/pkgs/development/python-modules/uamqp/default.nix
index 261e50b9afab..1a087c10d8f1 100644
--- a/pkgs/development/python-modules/uamqp/default.nix
+++ b/pkgs/development/python-modules/uamqp/default.nix
@@ -9,6 +9,7 @@
 , fetchpatch
 , fetchPypi
 , isPy3k
+, libcxxabi
 , openssl
 , Security
 , six
@@ -58,6 +59,10 @@ buildPythonPackage rec {
     enum34
   ];
 
+  LDFLAGS = lib.optionals stdenv.isDarwin [
+    "-L${lib.getLib libcxxabi}/lib"
+  ];
+
   dontUseCmakeConfigure = true;
 
   # Project has no tests
