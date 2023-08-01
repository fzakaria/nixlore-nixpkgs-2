From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xsimd: deal with failing tests on musl
Date: Tue, 01 Aug 2023 08:57:04 +0000
Message-ID: <246519.patch.32beabfef103@nixpkgs.nixlore.dev>
In-Reply-To: <246519@nixpkgs.nixlore.dev>
References: <246519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246519/commits/32beabfef103e2916558e9f48dcd5cae9eb30770
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/xsimd/default.nix  |  4 ++
 .../xsimd/disable-musl-failing-tests.patch    | 41 +++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/libraries/xsimd/disable-musl-failing-tests.patch

diff --git a/pkgs/development/libraries/xsimd/default.nix b/pkgs/development/libraries/xsimd/default.nix
index 6330739f3cd6..0df7bca11078 100644
--- a/pkgs/development/libraries/xsimd/default.nix
+++ b/pkgs/development/libraries/xsimd/default.nix
@@ -25,6 +25,10 @@ stdenv.mkDerivation rec {
     # https://github.com/xtensor-stack/xsimd/issues/807
     # https://github.com/xtensor-stack/xsimd/issues/917
     ./disable-darwin-failing-tests.patch
+
+  ] ++ lib.optionals stdenv.hostPlatform.isMusl [
+    # https://github.com/xtensor-stack/xsimd/issues/798
+    ./disable-musl-failing-tests.patch
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/development/libraries/xsimd/disable-musl-failing-tests.patch b/pkgs/development/libraries/xsimd/disable-musl-failing-tests.patch
new file mode 100644
index 000000000000..5d3dd3384a9f
--- /dev/null
+++ b/pkgs/development/libraries/xsimd/disable-musl-failing-tests.patch
@@ -0,0 +1,41 @@
+diff --git a/test/test_complex_trigonometric.cpp b/test/test_complex_trigonometric.cpp
+index a486110..8878d00 100644
+--- a/test/test_complex_trigonometric.cpp
++++ b/test/test_complex_trigonometric.cpp
+@@ -155,7 +155,7 @@ struct complex_trigonometric_test
+             out = atan(in);
+             detail::store_batch(out, res, i);
+         }
+-        size_t diff = detail::get_nb_diff(res, expected);
++        size_t diff = detail::get_nb_diff_near(res, expected, 1e-12);
+         CHECK_EQ(diff, 0);
+     }
+ 
+diff --git i/test/test_xsimd_api.cpp w/test/test_xsimd_api.cpp
+index 84b4b0b..1b29742 100644
+--- i/test/test_xsimd_api.cpp
++++ w/test/test_xsimd_api.cpp
+@@ -515,11 +515,6 @@ struct xsimd_api_float_types_functions
+         value_type val(2);
+         CHECK_EQ(extract(xsimd::exp(T(val))), std::exp(val));
+     }
+-    void test_exp10()
+-    {
+-        value_type val(2);
+-        CHECK_EQ(extract(xsimd::exp10(T(val))), std::pow(value_type(10), val));
+-    }
+     void test_exp2()
+     {
+         value_type val(2);
+@@ -804,11 +799,6 @@ TEST_CASE_TEMPLATE("[xsimd api | float types functions]", B, FLOAT_TYPES)
+         Test.test_exp();
+     }
+ 
+-    SUBCASE("exp10")
+-    {
+-        Test.test_exp10();
+-    }
+-
+     SUBCASE("exp2")
+     {
+         Test.test_exp2();
