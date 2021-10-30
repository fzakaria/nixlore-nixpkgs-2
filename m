From: "retonlage" <retonlage@retonlage.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cpprestsdk: init at 2.10.18
Date: Sat, 30 Oct 2021 18:16:32 +0000
Message-ID: <143876.patch.a251783d535d@nixpkgs.nixlore.dev>
In-Reply-To: <143876@nixpkgs.nixlore.dev>
References: <143876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143876/commits/a251783d535d8b237a47c59adbc79895866102fb
X-GitHub-Login: retonlage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/cpprestsdk/default.nix          | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/libraries/cpprestsdk/default.nix

diff --git a/pkgs/development/libraries/cpprestsdk/default.nix b/pkgs/development/libraries/cpprestsdk/default.nix
new file mode 100644
index 000000000000..f66c0109d51a
--- /dev/null
+++ b/pkgs/development/libraries/cpprestsdk/default.nix
@@ -0,0 +1,28 @@
+{ lib, stdenv, fetchFromGitHub, cmake, boost165, openssl, zlib, gcc9
+}:
+
+
+
+stdenv.mkDerivation {
+  pname = "libcpprestsdk";
+  version = "2.10.18";
+  buildInputs = [
+    boost165 openssl zlib
+  ];
+  nativeBuildInputs = [
+    cmake gcc9 
+  ];
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "cpprestsdk";
+    rev = "2.10.18";
+    sha256 = "07qyip57wyzpmlgyz1fri4ljmla7ar3isddvfkm8hzv6q35bx2rn";
+    fetchSubmodules = true;
+  };
+  meta = {
+    description = "Cloud-based client-server communication in native code using a modern asynchronous C++ API design";
+    homepage = "https://github.com/Microsoft/cpprestsdk";
+    license = lib.licenses.mit;
+    maintainers = [ "retonlage <retonlage@retonlage.xyz>" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 02cb9e4e66a0..f4e132caa931 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14209,6 +14209,8 @@ with pkgs;
 
   coccinelle = callPackage ../development/tools/misc/coccinelle { };
 
+  cpprestsdk = callPackage ../development/libraries/cpprestsdk { };
+
   cpptest = callPackage ../development/libraries/cpptest { };
 
   cppi = callPackage ../development/tools/misc/cppi { };
