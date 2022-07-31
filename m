From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lurk: init at 0.2.9
Date: Sun, 31 Jul 2022 05:46:14 +0000
Message-ID: <184126.patch.947bd8241854@nixpkgs.nixlore.dev>
In-Reply-To: <184126@nixpkgs.nixlore.dev>
References: <184126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184126/commits/947bd8241854409b1b82543bfec8d840a122ba1d
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/lurk/default.nix | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/tools/lurk/default.nix

diff --git a/pkgs/development/tools/lurk/default.nix b/pkgs/development/tools/lurk/default.nix
new file mode 100644
index 000000000000..3a7d00dea2cb
--- /dev/null
+++ b/pkgs/development/tools/lurk/default.nix
@@ -0,0 +1,23 @@
+{ lib, rustPlatform, fetchFromGitHub }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "lurk";
+  version = "0.2.9";
+
+  src = fetchFromGitHub {
+    owner = "jakwai01";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-Vvz1CWNpMbVpICL42VQHLM7AWSONGSXP5kfZ8rZlw8M=";
+  };
+
+  cargoSha256 = "sha256-AoFkgm13vj/18GOuSIgzs+xk82lSQ6zGpq4QVWcClv8=";
+
+  meta = with lib; {
+    description = "A simple and pretty alternative to strace";
+    homepage = "https://github.com/jakwai01/lurk";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ figsoda ];
+    platforms = [ "i686-linux" "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e13408727be4..5fb8a4065aa0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16295,6 +16295,8 @@ with pkgs;
       stdenv = overrideCC stdenv llvmPackages_9.clang;
     });
 
+  lurk = callPackage ../development/tools/lurk { };
+
   malt = callPackage ../development/tools/profiling/malt {};
 
   massif-visualizer = libsForQt5.callPackage ../development/tools/analysis/massif-visualizer { };
