From: "Robert T. McGibbon" <rmcgibbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.imagecodecs-lite: fix for python3.10
Date: Sun, 09 Jan 2022 22:43:08 +0000
Message-ID: <154197.patch.77bd93d66624@nixpkgs.nixlore.dev>
In-Reply-To: <154197@nixpkgs.nixlore.dev>
References: <154197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154197/commits/77bd93d66624a69f93f3ffe35e91a450cc09c4dd
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/imagecodecs-lite/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/imagecodecs-lite/default.nix b/pkgs/development/python-modules/imagecodecs-lite/default.nix
index 861a0ed0db3d..9c33ae754db8 100644
--- a/pkgs/development/python-modules/imagecodecs-lite/default.nix
+++ b/pkgs/development/python-modules/imagecodecs-lite/default.nix
@@ -12,6 +12,12 @@ buildPythonPackage rec {
     inherit pname version;
     sha256 = "0s4xb17qd7vimc46rafbjnibj4sf0lnv8cwl22k1h6zb7jhqmlcm";
   };
+  # this file is generated code from cython, but distributed on
+  # pypi. removing it forces cython to regenerate it from the
+  # actual source code
+  prePatch = ''
+    rm imagecodecs/_imagecodecs_lite.c
+  '';
 
   nativeBuildInputs = [
     cython
