From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulnix: add patch to fix flake8 failure
Date: Sun, 28 Jun 2020 08:26:19 +0000
Message-ID: <91708.patch.04cda296d871@nixpkgs.nixlore.dev>
In-Reply-To: <91708@nixpkgs.nixlore.dev>
References: <91708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91708/commits/04cda296d871ccad1f9596bff5a218a6593f72a1
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/vulnix/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/vulnix/default.nix b/pkgs/tools/security/vulnix/default.nix
index 59d8b8c08754..29066b00dd4f 100644
--- a/pkgs/tools/security/vulnix/default.nix
+++ b/pkgs/tools/security/vulnix/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, python3Packages, nix, ronn }:
+{ stdenv, fetchpatch, python3Packages, nix, ronn }:
 
 python3Packages.buildPythonApplication rec {
   pname = "vulnix";
@@ -9,6 +9,14 @@ python3Packages.buildPythonApplication rec {
     sha256 = "06dpdsnz1ih0syas3x25s557qpw0f4kmypvxwaffm734djg8klmi";
   };
 
+  patches = [
+    # https://github.com/flyingcircusio/vulnix/pull/64 -- flake8 fix
+    (fetchpatch {
+      url = "https://github.com/flyingcircusio/vulnix/commit/10c96d48d14d73cc27a22551c684e5bf5bedf884.patch";
+      sha256 = "080dnyq7ab2kg61z3zkf5y8yb1glqj1n6c032n8zw212v5kj4cxg";
+    })
+  ];
+
   outputs = [ "out" "doc" "man" ];
   nativeBuildInputs = [ ronn ];
 
