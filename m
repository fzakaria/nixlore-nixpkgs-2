From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gay: fix build
Date: Sun, 24 Apr 2022 08:11:37 +0000
Message-ID: <170062.patch.c083780b326a@nixpkgs.nixlore.dev>
In-Reply-To: <170062@nixpkgs.nixlore.dev>
References: <170062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170062/commits/c083780b326ada46cd8a6d6e6d97e353409c8463
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/gay/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/misc/gay/default.nix b/pkgs/tools/misc/gay/default.nix
index 799473a4b9f2..471ac86afcb7 100644
--- a/pkgs/tools/misc/gay/default.nix
+++ b/pkgs/tools/misc/gay/default.nix
@@ -1,16 +1,12 @@
-{ lib, python3Packages, fetchFromGitHub }:
+{ lib, python3Packages }:
 
 python3Packages.buildPythonApplication rec {
   pname = "gay";
   version = "1.2.8";
 
-  src = fetchFromGitHub {
-    owner = "ms-jpq";
-    repo = "gay";
-    # The repo doesn't have any tags
-    # This references version 1.2.8
-    rev = "1e3e96815c68214533a925c86a52b0acf832a359";
-    sha256 = "sha256-vouEFybcz27bcw/CpAGjFY8NYWQC+V0IE7h1a8XufZ0=";
+  src = python3Packages.fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-/4IHqAoJthKvNyKqUgnGOQkgbC0aBEZ+x6dmKWUHXh0=";
   };
 
   meta = with lib; {
