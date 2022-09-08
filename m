From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickstack: init at unstable-2021-01-26
Date: Thu, 08 Sep 2022 13:21:04 +0000
Message-ID: <190335.patch.563733036d51@nixpkgs.nixlore.dev>
In-Reply-To: <190335@nixpkgs.nixlore.dev>
References: <190335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190335/commits/563733036d5180672e9274394e963f7c6bdc1b6d
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/quickstack/default.nix | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/tools/quickstack/default.nix

diff --git a/pkgs/development/tools/quickstack/default.nix b/pkgs/development/tools/quickstack/default.nix
new file mode 100644
index 000000000000..e372df8b34c6
--- /dev/null
+++ b/pkgs/development/tools/quickstack/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, lib, fetchFromGitHub, fetchpatch, cmake, pkg-config, libiberty, libelf, binutils-unwrapped, zlib }:
+stdenv.mkDerivation {
+  pname = "quickstack";
+  version = "unstable-2021-01-26";
+
+  nativeBuildInputs = [ cmake pkg-config ];
+
+  buildInputs = [ libiberty libelf binutils-unwrapped zlib ];
+
+  src = fetchFromGitHub {
+    owner = "yoshinorim";
+    repo = "quickstack";
+    rev = "b853629a55fb7494b40c3bc52c743b428c73e39e";
+    sha256 = "1jzl37rmipk8n9s5sl8xrp1bhxgc0607qcpn74px0dli2xm9cvb2";
+  };
+
+  patches = [
+    (fetchpatch {
+      # Submitted upstream: https://github.com/yoshinorim/quickstack/pull/14
+      name = "find-deps-better.patch";
+      url = "https://github.com/lheckemann/quickstack/commit/c6bc165e6ea3c03af8769f216f9f437d9021257b.patch";
+      sha256 = "sha256-uCG75XAQQLcnye9S/MeIP77xhIVFOrF5MIni0941LVs=";
+    })
+  ];
+
+  meta = {
+    description = "Tool for low-overhead stack traces";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.lheckemann ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 739d6ea6e424..a0e33651cffd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10191,6 +10191,8 @@ with pkgs;
 
   quickbms = pkgsi686Linux.callPackage ../tools/archivers/quickbms { };
 
+  quickstack = pkgs.callPackage ../development/tools/quickstack { };
+
   q-text-as-data = callPackage ../tools/misc/q-text-as-data { };
 
   qalculate-gtk = callPackage ../applications/science/math/qalculate-gtk { };
