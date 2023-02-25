From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.google-apitools: remove
Date: Sat, 25 Feb 2023 11:07:43 +0000
Message-ID: <218215.patch.b5e64e88bbdc@nixpkgs.nixlore.dev>
In-Reply-To: <218215@nixpkgs.nixlore.dev>
References: <218215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218215/commits/b5e64e88bbdce6af9330024e601672d65ce95e31
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module is deprecated and unsupported by upstream. The replacement is
Google Cloud Client Library (https://github.com/googleapis/google-cloud-python)
---
 .../google-apitools/default.nix               | 70 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 72 deletions(-)
 delete mode 100644 pkgs/development/python-modules/google-apitools/default.nix

diff --git a/pkgs/development/python-modules/google-apitools/default.nix b/pkgs/development/python-modules/google-apitools/default.nix
deleted file mode 100644
index 550051c1d146..000000000000
--- a/pkgs/development/python-modules/google-apitools/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{ lib
-, buildPythonPackage
-, fasteners
-, fetchFromGitHub
-, gflags
-, httplib2
-, mock
-, oauth2client
-, pytestCheckHook
-, pythonOlder
-, six
-}:
-
-buildPythonPackage rec {
-  pname = "google-apitools";
-  version = "0.5.32";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = "apitools";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-Z9BTDU6KKCcjspVLi5mJqVZMYEapnMXLPL5BXsIKZAw=";
-  };
-
-  propagatedBuildInputs = [
-    fasteners
-    httplib2
-    oauth2client
-    six
-  ];
-
-  passthru.optional-dependencies = {
-    cli = [
-      gflags
-    ];
-  };
-
-  nativeCheckInputs = [
-    mock
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [
-    "apitools"
-  ];
-
-  disabledTests = [
-    # AttributeError: 'FieldList' object has no attribute '_FieldList__field'
-    "testPickle"
-    "testDecodeBadBase64BytesField"
-    "testConvertIdThatNeedsEscaping"
-    "testGeneration"
-  ];
-
-  disabledTestPaths = [
-    # Samples are partially postfixed with test
-    "samples"
-  ];
-
-  meta = with lib; {
-    description = "Collection of utilities to make it easier to build client-side tools";
-    homepage = "https://github.com/google/apitools";
-    changelog = "https://github.com/google/apitools/releases/tag/v${version}";
-    license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a8d444a0ed04..ff9a5ed3b1ad 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -98,6 +98,7 @@ mapAliases ({
   glances = throw "glances has moved to pkgs.glances"; # added 2020-20-28
   google_api_python_client = google-api-python-client; # added 2021-03-19
   googleapis_common_protos = googleapis-common-protos; # added 2021-03-19
+  google-apitools = throw "google-apitools was removed because it is deprecated and unsupported by upstream"; # added 2023-02-25
   graphite_api = throw "graphite_api was removed, because it is no longer maintained"; # added 2022-07-10
   graphite_beacon = throw "graphite_beacon was removed, because it is no longer maintained"; # added 2022-07-09
   grpc_google_iam_v1 = grpc-google-iam-v1; # added 2021-08-21
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b0482f822498..a315c85a4721 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3906,8 +3906,6 @@ self: super: with self; {
 
   google-api-python-client = callPackage ../development/python-modules/google-api-python-client { };
 
-  google-apitools = callPackage ../development/python-modules/google-apitools { };
-
   googleapis-common-protos = callPackage ../development/python-modules/googleapis-common-protos { };
 
   google-auth = callPackage ../development/python-modules/google-auth { };
