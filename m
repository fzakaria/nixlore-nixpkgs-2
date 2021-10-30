From: "tonlage" <wastedpotentialtonlage@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpprestsdk: init at 2.10.18
Date: Sat, 30 Oct 2021 18:01:57 +0000
Message-ID: <143873.patch.ea5ef8b6f780@nixpkgs.nixlore.dev>
In-Reply-To: <143873@nixpkgs.nixlore.dev>
References: <143873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143873/commits/ea5ef8b6f7802dcdd33098c7fcf7ce88724fe0ab
X-GitHub-Login: retonlage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/cpprestsdk/default.nix          | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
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
