From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trurl: 0.4 -> 0.6
Date: Mon, 17 Apr 2023 19:52:10 +0000
Message-ID: <226699.patch.018fe5d71b60@nixpkgs.nixlore.dev>
In-Reply-To: <226699@nixpkgs.nixlore.dev>
References: <226699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226699/commits/018fe5d71b603fd95ebc9930ec4596651bab3e78
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- upstream switched from using perl to python3 for running tests.
- the build process now relies on `curl-config` being present
- man pages now land in a separate output

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/tools/networking/trurl/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/trurl/default.nix b/pkgs/tools/networking/trurl/default.nix
index 0449a57c878d..1d8ac07d9feb 100644
--- a/pkgs/tools/networking/trurl/default.nix
+++ b/pkgs/tools/networking/trurl/default.nix
@@ -1,25 +1,27 @@
-{ lib, stdenv, fetchFromGitHub, curl, perl }:
+{ lib, stdenv, fetchFromGitHub, curl, python3, python3Packages }:
 
 stdenv.mkDerivation rec {
   pname = "trurl";
-  version = "0.4";
+  version = "0.6";
 
   src = fetchFromGitHub {
     owner = "curl";
     repo = pname;
     rev = "${pname}-${version}";
-    sha256 = "sha256-f9z0gPtHcn3iWFA6MT6ngok0nXBcd6zJ8Tjnb5Lzf6c=";
+    hash = "sha256-/Gf7T67LPzVPhjAqTvbLiJOqfKeWvwH/WHelJZTH4ZI=";
   };
 
+  outputs = [ "out" "dev" "man" ];
   separateDebugInfo = stdenv.isLinux;
 
   enableParallelBuilding = true;
 
+  nativeBuildInputs = [ curl ];
   buildInputs = [ curl ];
   makeFlags = [ "PREFIX=$(out)" ];
 
   doCheck = true;
-  checkInputs = [ perl ];
+  nativeCheckInputs = [ python3 python3Packages.packaging ];
   checkTarget = "test";
 
   meta = with lib; {
