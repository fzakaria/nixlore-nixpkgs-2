From: "ash lea" <example@thisismyactual.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] abseil-cpp: fix build for powerpc musl
Date: Mon, 11 Sep 2023 23:41:33 +0000
Message-ID: <254641.patch.78663198d26c@nixpkgs.nixlore.dev>
In-Reply-To: <254641@nixpkgs.nixlore.dev>
References: <254641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254641/commits/78663198d26c439ad29246d9432f57c16d167e32
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/abseil-cpp/202301.nix  |  4 ++++
 .../libraries/abseil-cpp/fix-ppc-musl.patch       | 15 +++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/development/libraries/abseil-cpp/fix-ppc-musl.patch

diff --git a/pkgs/development/libraries/abseil-cpp/202301.nix b/pkgs/development/libraries/abseil-cpp/202301.nix
index da5f1fc029e1..4b74f1e0607e 100644
--- a/pkgs/development/libraries/abseil-cpp/202301.nix
+++ b/pkgs/development/libraries/abseil-cpp/202301.nix
@@ -32,6 +32,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ gtest ];
 
+  patches = [
+    ./fix-ppc-musl.patch
+  ];
+
   meta = with lib; {
     description = "An open-source collection of C++ code designed to augment the C++ standard library";
     homepage = "https://abseil.io/";
diff --git a/pkgs/development/libraries/abseil-cpp/fix-ppc-musl.patch b/pkgs/development/libraries/abseil-cpp/fix-ppc-musl.patch
new file mode 100644
index 000000000000..14a84d3e1170
--- /dev/null
+++ b/pkgs/development/libraries/abseil-cpp/fix-ppc-musl.patch
@@ -0,0 +1,15 @@
+diff --git a/absl/base/internal/unscaledcycleclock_config.h b/absl/base/internal/unscaledcycleclock_config.h
+index 24b324ac..278131c6 100644
+--- a/absl/base/internal/unscaledcycleclock_config.h
++++ b/absl/base/internal/unscaledcycleclock_config.h
+@@ -21,7 +21,8 @@
+ 
+ // The following platforms have an implementation of a hardware counter.
+ #if defined(__i386__) || defined(__x86_64__) || defined(__aarch64__) || \
+-    defined(__powerpc__) || defined(__ppc__) || defined(__riscv) ||     \
++    ((defined(__powerpc__) || defined(__ppc__)) && (defined(__GLIBC) || defined(_AIX) || defined(__FreeBSD__))) || \
++    defined(__riscv) ||     \
+     defined(_M_IX86) || (defined(_M_X64) && !defined(_M_ARM64EC))
+ #define ABSL_HAVE_UNSCALED_CYCLECLOCK_IMPLEMENTATION 1
+ #else
+
