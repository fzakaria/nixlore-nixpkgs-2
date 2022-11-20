From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/27] python3Packages.pytz-deprecation-shim: Disable tests
Date: Sun, 20 Nov 2022 08:44:14 +0000
Message-ID: <202023.patch.75ce3d93c322@nixpkgs.nixlore.dev>
In-Reply-To: <202023@nixpkgs.nixlore.dev>
References: <202023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202023/commits/75ce3d93c322cfc6f9d24bd8ddeec80270e23eac
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are flaky and upstream doesn't care, and neither do we.

(cherry picked from commit 9b11f79c3759529ce17b3c0c12465b47e6cc5b06)
The package is a frequent pain on mass rebuilds, so it's worth picking.
---
 .../python-modules/pytz-deprecation-shim/default.nix          | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytz-deprecation-shim/default.nix b/pkgs/development/python-modules/pytz-deprecation-shim/default.nix
index eccf8399ee29..a05d11f4b7c3 100644
--- a/pkgs/development/python-modules/pytz-deprecation-shim/default.nix
+++ b/pkgs/development/python-modules/pytz-deprecation-shim/default.nix
@@ -38,7 +38,9 @@ buildPythonPackage rec {
   ];
 
   # https://github.com/pganssle/pytz-deprecation-shim/issues/27
-  doCheck = pythonAtLeast "3.9";
+  # https://github.com/pganssle/pytz-deprecation-shim/issues/30
+  # The test suite is just very flaky and breaks all the time
+  doCheck = false;
 
   meta = with lib; {
     description = "Shims to make deprecation of pytz easier";
