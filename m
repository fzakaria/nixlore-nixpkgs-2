From: "jacobi petrucciani" <j@cobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.slack-bolt: init at 1.16.1
Date: Tue, 03 Jan 2023 18:17:57 +0000
Message-ID: <208906.patch.e35d6ad9e2ad@nixpkgs.nixlore.dev>
In-Reply-To: <208906@nixpkgs.nixlore.dev>
References: <208906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208906/commits/e35d6ad9e2ad8ee93f67e35e7bd3d803e8c2a05e
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/slack-bolt/default.nix     | 118 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 120 insertions(+)
 create mode 100644 pkgs/development/python-modules/slack-bolt/default.nix

diff --git a/pkgs/development/python-modules/slack-bolt/default.nix b/pkgs/development/python-modules/slack-bolt/default.nix
new file mode 100644
index 000000000000..c1620f97d935
--- /dev/null
+++ b/pkgs/development/python-modules/slack-bolt/default.nix
@@ -0,0 +1,118 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, pytestCheckHook
+, aiohttp
+, boddle
+, boto3
+, bottle
+, chalice
+, cherrypy
+, django
+, falcon
+, fastapi
+, flask
+, flask-sockets
+, mock
+, moto
+, pyramid
+, pytest-asyncio
+, sanic
+, sanic-testing
+, slack-sdk
+, starlette
+, tornado
+, uvicorn
+, websockets
+}:
+
+buildPythonPackage rec {
+  pname = "slack-bolt";
+  version = "1.16.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "slackapi";
+    repo = "bolt-python";
+    rev = "v${version}";
+    hash = "sha256-xzEsTx+44ae++WxArxO2rhCsot+ELuhc0aZ44MXY0c4=";
+  };
+
+  propagatedBuildInputs = [ slack-sdk ];
+
+  pythonImportsCheck = [
+    "slack_bolt"
+  ];
+
+  passthru.optional-dependencies = {
+    async = [
+      aiohttp
+      websockets
+    ];
+    adapter = [
+      boddle
+      boto3
+      bottle
+      cherrypy
+      django
+      falcon
+      fastapi
+      flask
+      flask-sockets
+      pyramid
+      starlette
+      tornado
+      uvicorn
+    ] ++ lib.optionals (!stdenv.isDarwin) [
+      # server types that are broken on darwin
+      chalice
+      moto
+      sanic
+      sanic-testing
+    ];
+  };
+
+  nativeCheckInputs = [
+    mock
+    pytestCheckHook
+    pytest-asyncio
+  ] ++ passthru.optional-dependencies.async
+  ++ passthru.optional-dependencies.adapter;
+
+  disabledTestPaths = [
+    # disable tests that require credentials
+    "tests/slack_bolt_async/oauth/test_async_oauth_flow.py"
+    "tests/slack_bolt/oauth/test_oauth_flow.py"
+  ] ++ lib.optionals stdenv.isDarwin [
+    # disable tests that test broken things on darwin
+    "tests/adapter_tests_async/test_async_sanic.py"
+    "tests/adapter_tests/aws/test_aws_chalice.py"
+    "tests/adapter_tests/aws/test_aws_lambda.py"
+    "tests/adapter_tests/aws/test_lambda_s3_oauth_flow.py"
+  ];
+
+  # disable tests that test auth or end to end integration
+  disabledTests = [
+    "test_events"
+    "test_interactions"
+    "test_lazy_listeners"
+    "test_oauth"
+  ];
+
+  # patch out pytest-runner
+  preBuild = ''
+    sed -i '/pytest-runner/d' ./setup.py
+  '';
+
+  meta = with lib; {
+    description = "A framework to build Slack apps";
+    homepage = "https://github.com/slackapi/bolt-python";
+    changelog = "https://github.com/slackapi/bolt-python/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jpetrucciani ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 52de3d922e1d..0ef57e97f24c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10541,6 +10541,8 @@ self: super: with self; {
 
   skytemple-ssb-debugger = callPackage ../development/python-modules/skytemple-ssb-debugger { };
 
+  slack-bolt = callPackage ../development/python-modules/slack-bolt { };
+
   slack-sdk = callPackage ../development/python-modules/slack-sdk { };
 
   slackclient = callPackage ../development/python-modules/slackclient { };
