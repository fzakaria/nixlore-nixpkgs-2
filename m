From: "Noah D. Brenowitz" <nbren12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python37Packages.google-auth-oauthlib: disable webserver tests
Date: Tue, 16 Mar 2021 03:16:39 +0000
Message-ID: <116496.patch.1e48ad0403f2@nixpkgs.nixlore.dev>
In-Reply-To: <116496@nixpkgs.nixlore.dev>
References: <116496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116496/commits/1e48ad0403f20f73c67dccb782aff69c532d3d50
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tests fail in a sandboxed build on mac
---
 .../python-modules/google-auth-oauthlib/default.nix            | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/google-auth-oauthlib/default.nix b/pkgs/development/python-modules/google-auth-oauthlib/default.nix
index 7fa7200fbbe5..c350b9b27c4f 100644
--- a/pkgs/development/python-modules/google-auth-oauthlib/default.nix
+++ b/pkgs/development/python-modules/google-auth-oauthlib/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildPythonPackage
 , fetchPypi
 , click
@@ -28,6 +29,8 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTests = lib.optionals stdenv.isDarwin [ "test_run_local_server" ];
+
   meta = with lib; {
     description = "Google Authentication Library: oauthlib integration";
     homepage = "https://github.com/GoogleCloudPlatform/google-auth-library-python-oauthlib";
