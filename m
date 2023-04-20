From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xla: init
Date: Thu, 20 Apr 2023 15:28:47 +0000
Message-ID: <227287.patch.9dfd19bbb913@nixpkgs.nixlore.dev>
In-Reply-To: <227287@nixpkgs.nixlore.dev>
References: <227287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227287/commits/9dfd19bbb913ed50a6e9ecc67dd670bed702c875
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/xla/default.nix | 43 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/compilers/xla/default.nix

diff --git a/pkgs/development/compilers/xla/default.nix b/pkgs/development/compilers/xla/default.nix
new file mode 100644
index 000000000000..d77b97a1c55b
--- /dev/null
+++ b/pkgs/development/compilers/xla/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, pkgs
+, stdenv
+
+  # Build-time dependencies:
+, buildBazelPackage
+, fetchFromGitHub
+, bazel_5
+
+  # Python dependencies:
+
+  # Runtime dependencies:
+
+  # CUDA flags:
+, cudaSupport ? false
+, cudaPackages ? {}
+
+  # MKL:
+, mklSupport ? true
+}:
+
+buildBazelPackage {
+
+  pname = "xla";
+  version = "unstable-2023-04-20";
+
+  bazel = bazel_5;
+
+  src = fetchFromGitHub {
+    owner = "openxla";
+    repo = "xla";
+    rev = "2ff01e572618fad7169ebb347c186176fb049bf2";
+    hash = "";
+  };
+
+  meta = with lib; {
+    description = "XLA (Accelerated Linear Algebra) is an open-source machine learning (ML) compiler for GPUs, CPUs, and ML accelerators.";
+    homepage = "https://github.com/openxla/xla";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ GaetanLepage ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30d05d835e4e..597950577f27 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16462,6 +16462,8 @@ with pkgs;
     inherit (darwin) postLinkSignHook signingUtils;
   } // extraArgs; in self);
 
+  xla = callPackage ../development/compilers/xla { };
+
   yaml-language-server = nodePackages.yaml-language-server;
 
   # prolog
