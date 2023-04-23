From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.gemfileparser2: fix invalid specifier
Date: Sun, 23 Apr 2023 10:02:35 +0000
Message-ID: <227764.patch.877095c0f2ec@nixpkgs.nixlore.dev>
In-Reply-To: <227764@nixpkgs.nixlore.dev>
References: <227764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227764/commits/877095c0f2ec8720f31ead0f4218651759a18f18
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gemfileparser2/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/gemfileparser2/default.nix b/pkgs/development/python-modules/gemfileparser2/default.nix
index f6a2c0877bfd..4a24fb07d7b1 100644
--- a/pkgs/development/python-modules/gemfileparser2/default.nix
+++ b/pkgs/development/python-modules/gemfileparser2/default.nix
@@ -20,6 +20,12 @@ buildPythonPackage rec {
 
   dontConfigure = true;
 
+  postPatch = ''
+    # https://github.com/nexB/gemfileparser2/pull/8
+    substituteInPlace setup.cfg \
+      --replace ">=3.6.*" ">=3.6"
+  '';
+
   nativeBuildInputs = [
     setuptools-scm
   ];
