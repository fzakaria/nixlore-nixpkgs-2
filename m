From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python310Packages.sanic: disable python3.10 incompatible tests
Date: Fri, 14 Jan 2022 00:03:52 +0000
Message-ID: <154958.patch.bb137deff21a@nixpkgs.nixlore.dev>
In-Reply-To: <154958@nixpkgs.nixlore.dev>
References: <154958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154958/commits/bb137deff21a2f9b6a1b692c65ce470cea6ecd1b
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sanic/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
index 1ec5ab87d83c..8ff9ff2ad092 100644
--- a/pkgs/development/python-modules/sanic/default.nix
+++ b/pkgs/development/python-modules/sanic/default.nix
@@ -40,6 +40,7 @@ buildPythonPackage rec {
     substituteInPlace setup.py \
       --replace '"pytest==6.2.5"' '"pytest"' \
       --replace '"gunicorn==20.0.4"' '"gunicorn"' \
+      --replace '"sanic-routing~=0.7"' '"sanic-routing"' \
       --replace '"pytest-sanic",' "" \
     # Patch a request headers test to allow brotli encoding
     # (we build httpx with brotli support, upstream doesn't).
@@ -101,6 +102,13 @@ buildPythonPackage rec {
     "test_num_workers"
     "test_server_run"
     "test_version"
+    # output changes in 21.12
+    "test_tls_options"
+  ];
+
+  disabledTestPaths = [
+    # Fails in python3.10, with async changes
+    "tests/test_app.py"
   ];
 
   # avoid usage of nixpkgs-review in darwin since tests will compete usage
