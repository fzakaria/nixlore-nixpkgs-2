From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.objax: 1.6.0 -> 1.7.0
Date: Fri, 15 Sep 2023 15:05:28 +0000
Message-ID: <255310.patch.0eab4700b76b@nixpkgs.nixlore.dev>
In-Reply-To: <255310@nixpkgs.nixlore.dev>
References: <255310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255310/commits/0eab4700b76b41eb82f14ac7a44f280cc0fe6bc6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/objax/default.nix          | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/objax/default.nix b/pkgs/development/python-modules/objax/default.nix
index 957d58207156..c5045a771f59 100644
--- a/pkgs/development/python-modules/objax/default.nix
+++ b/pkgs/development/python-modules/objax/default.nix
@@ -1,5 +1,5 @@
 { lib
-, fetchFromGitHub
+, fetchPypi
 , buildPythonPackage
 , jax
 , jaxlib
@@ -12,13 +12,19 @@
 
 buildPythonPackage rec {
   pname = "objax";
-  version = "1.6.0";
+  version = "1.7.0";
 
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = "objax";
-    rev = "v${version}";
-    hash = "sha256-/6tZxVDe/3C53Re14odU9VA3mKvSj9X3/xt6bHFLHwQ=";
+  # The latest release (1.7.0) has not been tagged on GitHub. Thus, we fallback to fetchPypi.
+  # An issue has been opened upstream: https://github.com/google/objax/issues/263
+  # src = fetchFromGitHub {
+  #   owner = "google";
+  #   repo = "objax";
+  #   rev = "v${version}";
+  #   hash = "";
+  # };
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-92Z5RxYoWkMAqyF7H/MagPnC4pfXks5k9zmjvo+Z2Mc=";
   };
 
   # Avoid propagating the dependency on `jaxlib`, see
