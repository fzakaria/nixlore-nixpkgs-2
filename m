From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pytest-flask: disable flaky test on darwin
Date: Sat, 25 Feb 2023 09:42:08 +0000
Message-ID: <218198.patch.3954f4ea1303@nixpkgs.nixlore.dev>
In-Reply-To: <218198@nixpkgs.nixlore.dev>
References: <218198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218198/commits/3954f4ea130357140175d300b06798b4b24dfb72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-flask/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-flask/default.nix b/pkgs/development/python-modules/pytest-flask/default.nix
index 4db1967dc609..f972070f53f2 100644
--- a/pkgs/development/python-modules/pytest-flask/default.nix
+++ b/pkgs/development/python-modules/pytest-flask/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildPythonPackage
 , fetchPypi
 , flask
@@ -42,6 +43,10 @@ buildPythonPackage rec {
     "pytest_flask"
   ];
 
+  pytestFlagsArray = lib.optionals stdenv.isDarwin [
+    "--ignore=tests/test_live_server.py"
+  ];
+
   meta = with lib; {
     description = "A set of pytest fixtures to test Flask applications";
     homepage = "https://pytest-flask.readthedocs.io/";
