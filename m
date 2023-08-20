From: "Keegan Carruthers-Smith" <keegan.csmith@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.readability-lxml: disable broken test on darwin
Date: Sun, 20 Aug 2023 19:43:22 +0000
Message-ID: <250407.patch.a28902c72d7f@nixpkgs.nixlore.dev>
In-Reply-To: <250407@nixpkgs.nixlore.dev>
References: <250407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250407/commits/a28902c72d7ff9c1b1e41bf0ac5fc08936d3f1a8
X-GitHub-Login: keegancsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test is broken on darwin. The test is fixed in master for
readability-lxml, but the fix requires pulling in a few dependencies
which are not packaged in nixpkgs.
---
 .../development/python-modules/readability-lxml/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/readability-lxml/default.nix b/pkgs/development/python-modules/readability-lxml/default.nix
index cca38cd71ae5..f7280160d116 100644
--- a/pkgs/development/python-modules/readability-lxml/default.nix
+++ b/pkgs/development/python-modules/readability-lxml/default.nix
@@ -31,8 +31,12 @@ buildPythonPackage rec {
     timeout-decorator
   ];
 
+  disabledTests = [
+    # Test is broken on darwin. Fix in master from https://github.com/buriy/python-readability/pull/178
+    "test_many_repeated_spaces"
+  ];
+
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "Fast python port of arc90's readability tool";
     homepage = "https://github.com/buriy/python-readability";
     license = licenses.asl20;
