From: "Ryan Lahfa" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bottleneck: unbreak package
Date: Mon, 18 Apr 2022 02:07:04 +0000
Message-ID: <169149.patch.6c86ec6de179@nixpkgs.nixlore.dev>
In-Reply-To: <169149@nixpkgs.nixlore.dev>
References: <169149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169149/commits/6c86ec6de17981b8e66e3d6182a35ea85d603cdc
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This disables the `test_make_c_files`, which fails with the following trace:
```
E           FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/5jhaxfpn8cwjs8zrpw35b3g9mids4ncn-python3.9-Bottleneck-1.3.4/lib/python3.9/site-packages/bottleneck/tests/data/template_test/test_template.c'

/nix/store/5jhaxfpn8cwjs8zrpw35b3g9mids4ncn-python3.9-Bottleneck-1.3.4/lib/python3.9/site-packages/bottleneck/src/bn_template.py:26: FileNotFoundError
```
Call site being: `/nix/store/5jhaxfpn8cwjs8zrpw35b3g9mids4ncn-python3.9-Bottleneck-1.3.4/lib/python3.9/site-packages/bottleneck/tests/test_template.py:14:`

It seems like a test data file is not installed over `$out`, it might be related to a missing `package_data` directive in the `setup.py`, this test is quite simple and can be fixed in the future with extra efforts.
---
 pkgs/development/python-modules/bottleneck/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bottleneck/default.nix b/pkgs/development/python-modules/bottleneck/default.nix
index 7b8334ee36c1..a435681a5d01 100644
--- a/pkgs/development/python-modules/bottleneck/default.nix
+++ b/pkgs/development/python-modules/bottleneck/default.nix
@@ -21,8 +21,12 @@ buildPythonPackage rec {
   '';
 
   checkInputs = [ pytest nose ];
+  # test_make_c_files expect a missing test data file, therefore, the test fails.
   checkPhase = ''
-    py.test -p no:warnings $out/${python.sitePackages}
+    py.test \
+      -p no:warnings \
+      -k 'not test_make_c_files' \
+      $out/${python.sitePackages}
   '';
 
   meta = with lib; {
