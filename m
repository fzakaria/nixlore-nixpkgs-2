From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python.pkgs.protobuf: add google.protobuf to pythonImportsCheck
Date: Mon, 22 Nov 2021 16:22:10 +0000
Message-ID: <147016.patch.e106e3e01abf@nixpkgs.nixlore.dev>
In-Reply-To: <147016@nixpkgs.nixlore.dev>
References: <147016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147016/commits/e106e3e01abf0f72057868db7bc1295c5176002b
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/protobuf/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/protobuf/default.nix b/pkgs/development/python-modules/protobuf/default.nix
index 7dc1e8abd03b..87a57a3bba23 100644
--- a/pkgs/development/python-modules/protobuf/default.nix
+++ b/pkgs/development/python-modules/protobuf/default.nix
@@ -42,7 +42,9 @@ buildPythonPackage {
   setupPyGlobalFlags = lib.optional (lib.versionAtLeast protobuf.version "2.6.0")
     "--cpp_implementation";
 
-  pythonImportsCheck = lib.optionals (lib.versionAtLeast protobuf.version "2.6.0") [
+  pythonImportsCheck = [
+    "google.protobuf"
+  ] ++ lib.optionals (lib.versionAtLeast protobuf.version "2.6.0") [
     "google.protobuf.internal._api_implementation" # Verify that --cpp_implementation worked
   ];
 
