From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dnspython: disable network tests
Date: Fri, 11 Feb 2022 18:29:32 +0000
Message-ID: <159310.patch.1250ebf8bcfb@nixpkgs.nixlore.dev>
In-Reply-To: <159310@nixpkgs.nixlore.dev>
References: <159310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159310/commits/1250ebf8bcfbf85ce152be6f498f24a9696df8ec
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dnspython/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/dnspython/default.nix b/pkgs/development/python-modules/dnspython/default.nix
index 40b3d7a36dec..741570ac9a11 100644
--- a/pkgs/development/python-modules/dnspython/default.nix
+++ b/pkgs/development/python-modules/dnspython/default.nix
@@ -24,6 +24,14 @@ buildPythonPackage rec {
   disabledTests = [
     # dns.exception.SyntaxError: protocol not found
     "test_misc_good_WKS_text"
+    # attempts to do dns resolution
+    "testFromFile"
+    "testInclude"
+    "testToFileBinary"
+    "testToFileFilename"
+    "testToFileTextual"
+    "testToText"
+    "testTorture1"
   ];
 
   nativeBuildInputs = [
