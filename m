From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/48] python3Packages.orjson: skip a problematic test
Date: Fri, 19 Aug 2022 21:50:03 +0000
Message-ID: <187517.patch.6542027984bb@nixpkgs.nixlore.dev>
In-Reply-To: <187517@nixpkgs.nixlore.dev>
References: <187517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187517/commits/6542027984bb08ccd80f59ff886e865c9046457a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For nixpkgs master we updated instead in PR #186580
---
 pkgs/development/python-modules/orjson/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix
index d639f6567293..0b81edb0fae6 100644
--- a/pkgs/development/python-modules/orjson/default.nix
+++ b/pkgs/development/python-modules/orjson/default.nix
@@ -49,6 +49,13 @@ buildPythonPackage rec {
     xxhash
   ];
 
+  disabledTests = [
+    # https://github.com/ijl/orjson/issues/293
+    # The upstream patch doesn't apply to our orjson version.
+    "test_datetime_partial_second_zoneinfo"
+    "test_datetime_partial_second_pytz"
+  ];
+
   pythonImportsCheck = [ pname ];
 
   meta = with lib; {
