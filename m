From: "Mikhail Klementev" <blame@dumpstack.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] symcc: init at 1.0
Date: Sun, 29 Nov 2020 11:45:59 +0000
Message-ID: <105357.patch.822b3860a74d@nixpkgs.nixlore.dev>
In-Reply-To: <105357@nixpkgs.nixlore.dev>
References: <105357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105357/commits/822b3860a74d1c27391b83ae9bd0e95f4021165b
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/symcc/default.nix | 36 +++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/tools/security/symcc/default.nix

diff --git a/pkgs/tools/security/symcc/default.nix b/pkgs/tools/security/symcc/default.nix
new file mode 100644
index 000000000000..0b2ffb66b5fb
--- /dev/null
+++ b/pkgs/tools/security/symcc/default.nix
@@ -0,0 +1,36 @@
+{ stdenv
+, fetchFromGitHub
+, cmake
+, ninja
+, llvm_9
+, clang_9
+, z3
+}:
+
+stdenv.mkDerivation rec {
+  pname = "symcc";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "eurecom-s3";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "152b8p861rhdixh63qxk01xb1fpc500mi3sxrw0j5lsq974wbi6a";
+  };
+
+  nativeBuildInputs = [
+    cmake ninja llvm_9 clang_9
+  ];
+
+  buildInputs = [
+    z3
+  ];
+
+  meta = with stdenv.lib; {
+    description = "efficient compiler-based symbolic execution";
+    homepage = "http://www.s3.eurecom.fr/tools/symbolic_execution/symcc.html";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dump_stack ];
+    platforms = platforms.linux;
+  };
+}
