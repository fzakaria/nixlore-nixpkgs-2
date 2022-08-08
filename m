From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.protobuf: 3.19.4 -> 4.21.5
Date: Mon, 08 Aug 2022 22:29:48 +0000
Message-ID: <185733.patch.8481f855270f@nixpkgs.nixlore.dev>
In-Reply-To: <185733@nixpkgs.nixlore.dev>
References: <185733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185733/commits/8481f855270f9c37dcc2293891197f5f944d0971
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/protobuf/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/protobuf/default.nix b/pkgs/development/python-modules/protobuf/default.nix
index ee1d0bbffb5a..0b6ed53e2d8b 100644
--- a/pkgs/development/python-modules/protobuf/default.nix
+++ b/pkgs/development/python-modules/protobuf/default.nix
@@ -14,7 +14,12 @@
 }:
 
 buildPythonPackage {
-  inherit (protobuf) pname src version;
+  inherit (protobuf) pname src;
+  version =
+    if lib.versionAtLeast protobuf.version "3.21" then
+      "4.21.5" # Version source: https://github.com/protocolbuffers/protobuf/blob/v21.5/version.json#L13
+    else protobuf.version;
+
   inherit disabled;
   doCheck = doCheck && !isPy27; # setuptools>=41.4 no longer collects correctly on python2
 
