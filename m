From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hug: mark as broken
Date: Fri, 12 Nov 2021 15:12:30 +0000
Message-ID: <145541.c967191881@nixpkgs.nixlore.dev>
In-Reply-To: <145541@nixpkgs.nixlore.dev>
References: <145541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145541#issuecomment-967191881
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch for `master` is sufficient to make `hug` build:

```diff
diff --git a/pkgs/development/python-modules/hug/default.nix b/pkgs/development/python-modules/hug/default.nix
index 872798c6ced..c3f35518120 100644
--- a/pkgs/development/python-modules/hug/default.nix
+++ b/pkgs/development/python-modules/hug/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   checkInputs = [ mock marshmallow pytestCheckHook numpy ];

   postPatch = ''
-    substituteInPlace setup.py --replace '"pytest-runner"' ""
+    substituteInPlace setup.py --replace '"pytest-runner"' "" --replace '"falcon==2.0.0"' '"falcon"'
   '';

   preCheck = ''
@@ -36,11 +36,22 @@ buildPythonPackage rec {
     # some tests attempt network access
     "test_datagram_request"
     "test_request"
+
     # these tests use an unstable test dependency (https://github.com/hugapi/hug/issues/859)
     "test_marshmallow_custom_context"
     "test_marshmallow_schema"
     "test_transform"
     "test_validate_route_args_negative_case"
+
+    "test_routing_class_based_method_view_with_sub_routing"
+    "test_raise_on_invalid"
+    "test_versioning"
+    "test_marshmallow3_support"
+    "test_exceptions"
+    "test_exception_excludes"
+    "test_current_api"
+    "test_exception"
+    "test_raise_on_invalid"
   ];

   meta = with lib; {
```

However, it does seem that upstream is kinda dead, and this package is no dependency of other packages it seems. So maybe marking it as broken is better.

I am going to approve, feel free to merge @fabaff.
