From: "Dmitry Bogatov" <serenity@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.requests: build offline documentation
Date: Wed, 14 Sep 2022 01:58:55 +0000
Message-ID: <191138.patch.34270afec9cc@nixpkgs.nixlore.dev>
In-Reply-To: <191138@nixpkgs.nixlore.dev>
References: <191138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191138/commits/34270afec9ccd9d7e0ad7d99213cf641ce364f94
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since sphinx depends on "requests", attempt to put "sphinxHook" into
nativeBuildInputs of "requests" results in infinite recursion (which Nix fails
to recognize).

As work-around documentation is built in separate derivation with well-crafted
name and attached to "requests" derivation. For most purposes it works like
normal multi-output derivation, except making "sphinx" input of another
derivation does not automatically make documentation available. Luckily, this
is rarely (if ever) needed.
---
 .../python-modules/requests/default.nix       | 143 ++++++++++--------
 1 file changed, 80 insertions(+), 63 deletions(-)

diff --git a/pkgs/development/python-modules/requests/default.nix b/pkgs/development/python-modules/requests/default.nix
index 5eab25fa3e15..361795af498f 100644
--- a/pkgs/development/python-modules/requests/default.nix
+++ b/pkgs/development/python-modules/requests/default.nix
@@ -5,7 +5,7 @@
 , certifi
 , chardet
 , charset-normalizer
-, fetchPypi
+, fetchFromGitHub
 , idna
 , pysocks
 , pytest-mock
@@ -13,83 +13,100 @@
 , pytestCheckHook
 , pythonOlder
 , urllib3
+, sphinxHook
 }:
 
-buildPythonPackage rec {
+let
   pname = "requests";
   version = "2.28.1";
-  disabled = pythonOlder "3.7";
 
-  __darwinAllowLocalNetworking = true;
+  src = fetchFromGitHub {
+    owner = "psf";
+    repo = "requests";
+    rev = "v${version}";
+    sha256 = "sha256-tHr0IJo6Ry3/6hptlDMqg+ScH3fHDyHOSxJKwFiT+/0=";
+  };
+
+  doc = stdenv.mkDerivation {
+    inherit src;
+    name = "${pname}-${version}-doc";
+
+    nativeBuildInputs = [ sphinxHook ];
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-fFWZsQL+3apmHIJsVqtP7ii/0X9avKHrvj5/GdfJeYM=";
+    dontBuild = true;
+    dontInstall = true;
   };
 
-  patches = [
-    # Use the default NixOS CA bundle from the certifi package
-    ./0001-Prefer-NixOS-Nix-default-CA-bundles-over-certifi.patch
-  ];
+  requests = buildPythonPackage rec {
+    inherit pname version src;
+    disabled = pythonOlder "3.7";
 
-  propagatedBuildInputs = [
-    brotlicffi
-    certifi
-    charset-normalizer
-    idna
-    urllib3
-  ];
+    __darwinAllowLocalNetworking = true;
 
-  passthru.optional-dependencies = {
-    security = [];
-    socks = [
-      pysocks
+    patches = [
+      # Use the default NixOS CA bundle from the certifi package
+      ./0001-Prefer-NixOS-Nix-default-CA-bundles-over-certifi.patch
     ];
-    use_chardet_on_py3 = [
-      chardet
+
+    propagatedBuildInputs = [
+      brotlicffi
+      certifi
+      charset-normalizer
+      idna
+      urllib3
     ];
-  };
 
-  checkInputs = [
-    pytest-mock
-    pytest-xdist
-    pytestCheckHook
-  ]
-  ++ passthru.optional-dependencies.socks;
+    passthru.optional-dependencies = {
+      security = [];
+      socks = [
+        pysocks
+      ];
+      use_chardet_on_py3 = [
+        chardet
+      ];
+    };
 
-  disabledTests = [
-    # Disable tests that require network access and use httpbin
-    "requests.api.request"
-    "requests.models.PreparedRequest"
-    "requests.sessions.Session"
-    "requests"
-    "test_redirecting_to_bad_url"
-    "test_requests_are_updated_each_time"
-    "test_should_bypass_proxies_pass_only_hostname"
-    "test_urllib3_pool_connection_closed"
-    "test_urllib3_retries"
-    "test_use_proxy_from_environment"
-    "TestRequests"
-    "TestTimeout"
-  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
-    # Fatal Python error: Aborted
-    "test_basic_response"
-    "test_text_response"
-  ];
+    checkInputs = [
+      pytest-mock
+      pytest-xdist
+      pytestCheckHook
+    ]
+    ++ passthru.optional-dependencies.socks;
 
-  disabledTestPaths = lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
-    # Fatal Python error: Aborted
-    "tests/test_lowlevel.py"
-  ];
+    disabledTests = [
+      # Disable tests that require network access and use httpbin
+      "requests.api.request"
+      "requests.models.PreparedRequest"
+      "requests.sessions.Session"
+      "requests"
+      "test_redirecting_to_bad_url"
+      "test_requests_are_updated_each_time"
+      "test_should_bypass_proxies_pass_only_hostname"
+      "test_urllib3_pool_connection_closed"
+      "test_urllib3_retries"
+      "test_use_proxy_from_environment"
+      "TestRequests"
+      "TestTimeout"
+    ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
+      # Fatal Python error: Aborted
+      "test_basic_response"
+      "test_text_response"
+    ];
+
+    disabledTestPaths = lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
+      # Fatal Python error: Aborted
+      "tests/test_lowlevel.py"
+    ];
 
-  pythonImportsCheck = [
-    "requests"
-  ];
+    pythonImportsCheck = [
+      "requests"
+    ];
 
-  meta = with lib; {
-    description = "HTTP library for Python";
-    homepage = "http://docs.python-requests.org/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ fab ];
+    meta = with lib; {
+      description = "HTTP library for Python";
+      homepage = "http://docs.python-requests.org/";
+      license = licenses.asl20;
+      maintainers = with maintainers; [ fab ];
+    };
   };
-}
+in requests // { inherit doc; }
