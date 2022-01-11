From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verible: init at 0.0-1789-g43d1b6fe
Date: Tue, 11 Jan 2022 03:46:29 +0000
Message-ID: <154411.patch.dfb9911461f2@nixpkgs.nixlore.dev>
In-Reply-To: <154411@nixpkgs.nixlore.dev>
References: <154411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154411/commits/dfb9911461f257352ca8c8fbe98ef21ff5e19dd8
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial addition of verible, a suite of SystemVerilog development
tools such as linting, formatting and a language server.

https://github.com/chipsalliance/verible

(I am also one of the maintainers of the Verible project)

Signed-off-by: Henner Zeller <h.zeller@acm.org>
---
 pkgs/development/tools/verible/default.nix | 41 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/tools/verible/default.nix

diff --git a/pkgs/development/tools/verible/default.nix b/pkgs/development/tools/verible/default.nix
new file mode 100644
index 000000000000..61ea3ffe9909
--- /dev/null
+++ b/pkgs/development/tools/verible/default.nix
@@ -0,0 +1,41 @@
+{ lib, stdenv, fetchFromGitHub, buildBazelPackage, flex, bison, python3 }:
+
+buildBazelPackage rec {
+  pname = "verible";
+  version = "0.0-1789-g43d1b6fe";
+
+  src = fetchFromGitHub {
+    owner = "chipsalliance";
+    repo = "verible";
+    rev = "v${version}";
+    sha256 = "0szs1ld9rqibcjv7x0527c1fkbvm0i81jjkw7branq51z7ywgn4k";
+  };
+
+  nativeBuildInputs = [ flex bison python3 ];
+
+  # These environment variables are read in the build process to skip
+  # calling git extracting it from the repository.
+  GIT_DATE = "2021-12-21";
+  GIT_VERSION = "v${version}";
+
+  bazelTarget = ":install-binaries";
+
+  fetchAttrs = {
+    sha256 = "01zhrdn1v41m9y0nbgs3hk8knq1kg3kchrdiwhkjz4718q5y4bvc";
+  };
+
+  buildAttrs = {
+    installPhase = ''
+      bazel run :install -c opt -- $out/bin
+    '';
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/chipsalliance/verible";
+    description = ''Suite of SystemVerilog developer tools, including a
+                    style-linter, indexer, formatter, and language server.'';
+    license = licenses.asl20;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ hzeller ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2189ee4ac55b..19e0f7f9e196 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10547,6 +10547,8 @@ with pkgs;
 
   verco = callPackage ../applications/version-management/verco { };
 
+  verible = callPackage ../development/tools/verible { };
+
   verilator = callPackage ../applications/science/electronics/verilator {};
 
   verilog = callPackage ../applications/science/electronics/verilog {
