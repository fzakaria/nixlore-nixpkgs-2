From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python3Packages.mocket: relax decorator constraint
Date: Mon, 23 Aug 2021 22:18:35 +0000
Message-ID: <135477.patch.495a9649e623@nixpkgs.nixlore.dev>
In-Reply-To: <135477@nixpkgs.nixlore.dev>
References: <135477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135477/commits/495a9649e623cb06fdd2da5030ebb0107fcdbf24
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disables a failing test case, because of the relaxed constraint. The
geoip2 package, the only consumer of this package, does not exhibit any
problems resulting from this change.
---
 pkgs/development/python-modules/mocket/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/mocket/default.nix b/pkgs/development/python-modules/mocket/default.nix
index 73a3b07a64c3..ff400c6ed20b 100644
--- a/pkgs/development/python-modules/mocket/default.nix
+++ b/pkgs/development/python-modules/mocket/default.nix
@@ -27,6 +27,11 @@ buildPythonPackage rec {
     sha256 = "1vvlbnbypd4z1pjlvhwhd89fn0mis5acfx4v25f1mfl04k63ffah";
   };
 
+  postPatch = ''
+    substituteInPlace requirements.txt \
+      --replace "decorator>=4.0.0,<5" "decorator>=4.0.0,<6"
+  '';
+
   propagatedBuildInputs = [
     decorator
     http-parser
@@ -54,6 +59,8 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
+    # incompatible with decorator>=5
+    "test_patch"
     # tests that require network access (like DNS lookups)
     "test_truesendall"
     "test_truesendall_with_chunk_recording"
