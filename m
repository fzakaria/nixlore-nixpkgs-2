From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] clew: init at 0.10
Date: Tue, 05 Apr 2022 01:32:08 +0000
Message-ID: <167259.patch.85d9d1953c49@nixpkgs.nixlore.dev>
In-Reply-To: <167259@nixpkgs.nixlore.dev>
References: <167259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167259/commits/85d9d1953c49f750c77d5ae24cd69bc20f677f60
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...needed for opensubdiv
---
 .../libraries/opencl-clew/default.nix         | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/libraries/opencl-clew/default.nix

diff --git a/pkgs/development/libraries/opencl-clew/default.nix b/pkgs/development/libraries/opencl-clew/default.nix
new file mode 100644
index 000000000000..94d5dca927ef
--- /dev/null
+++ b/pkgs/development/libraries/opencl-clew/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+}:
+
+# Used by opensubdiv and blender
+let
+  pname = "clew";
+  version = "0.10";
+in
+stdenv.mkDerivation {
+  inherit pname version;
+
+  nativeBuildInputs = [ cmake ];
+
+  src = fetchFromGitHub {
+    owner = "martijnberger";
+    repo = pname;
+    rev = version;
+    hash = "sha256-51HkWGHlvk0d7jayCqy+nInY7C/EUIex1+LO5FjL74c=";
+  };
+
+  meta = {
+    maintainers = [ lib.maintainers.SomeoneSerge ];
+    license = lib.licenses.boost;
+    changelog = "https://github.com/martijnberger/clew/releases/tag/${version}";
+    description = "The OpenCL Extension Wrangler Library";
+    homepage = "https://github.com/martijnberger/clew";
+    paltforms = lib.platforms.linux; # upstream mentions windows and darwin support too
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f5aadbb15048..23ad861216d7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -289,6 +289,8 @@ with pkgs;
 
   chrysalis = callPackage ../applications/misc/chrysalis { };
 
+  clew = callPackage ../development/libraries/opencl-clew { };
+
   clifm = callPackage ../applications/misc/clifm { };
 
   clj-kondo = callPackage ../development/tools/clj-kondo { };
