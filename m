From: "Romanos Skiadas" <rski@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memray: init at 1.1.0
Date: Sat, 11 Jun 2022 00:10:05 +0000
Message-ID: <177234.patch.5fb19e9cc368@nixpkgs.nixlore.dev>
In-Reply-To: <177234@nixpkgs.nixlore.dev>
References: <177234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177234/commits/5fb19e9cc368e494e754dfadb3940dd61343e60e
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/memray/default.nix | 25 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/tools/memray/default.nix

diff --git a/pkgs/development/tools/memray/default.nix b/pkgs/development/tools/memray/default.nix
new file mode 100644
index 000000000000..5996dccedb1d
--- /dev/null
+++ b/pkgs/development/tools/memray/default.nix
@@ -0,0 +1,25 @@
+{ lib, libunwind, lz4, fetchFromGitHub, python3Packages }:
+
+with python3Packages; buildPythonApplication rec {
+  pname = "memray";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "bloomberg";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-EiAwxV6jtb/oG+aaWLnF96h1ElyTI8HXt/4wIN3Y10M=";
+  };
+
+  doCheck = false;
+
+  buildInputs = [ cython lz4 libunwind ];
+  propagatedBuildInputs = [ rich jinja2 ];
+
+  meta = with lib; {
+    description = "Memray is a memory profiler for Python";
+    license = licenses.asl20;
+    homepage = "https://github.com/bloomberg/memray";
+    maintainers = with maintainers; [ rski ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 899a1823ed86..ccd59815a263 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7768,6 +7768,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security DiskArbitration Foundation;
   };
 
+  memray = callPackage ../development/tools/memray { };
+
   memtester = callPackage ../tools/system/memtester { };
 
   mesa-demos = callPackage ../tools/graphics/mesa-demos { };
