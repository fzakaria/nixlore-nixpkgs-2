From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/37] python310Packages.orjson: disable two tzdata tests
Date: Sun, 14 Aug 2022 06:00:05 +0000
Message-ID: <186572.patch.f5570f84cef4@nixpkgs.nixlore.dev>
In-Reply-To: <186572@nixpkgs.nixlore.dev>
References: <186572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186572/commits/f5570f84cef42f2b8cc90ca5b9bd088b91b74906
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With tzdata being updated to 2022b in staging right now, two tests in
orjson begin to fail due to changes in the Europe/Amsterdam timezone.
---
 pkgs/development/python-modules/orjson/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix
index 831d24fc73e0..bfec15ff0574 100644
--- a/pkgs/development/python-modules/orjson/default.nix
+++ b/pkgs/development/python-modules/orjson/default.nix
@@ -52,6 +52,15 @@ buildPythonPackage rec {
     xxhash
   ];
 
+  disabledTests = [
+    # Disable the partial second tests until the following is fixed:
+    #
+    #   https://github.com/ijl/orjson/issues/293
+    #
+    "test_datetime_partial_second_zoneinfo"
+    "test_datetime_partial_second_pytz"
+  ];
+
   pythonImportsCheck = [ pname ];
 
   meta = with lib; {
