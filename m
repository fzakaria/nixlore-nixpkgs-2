From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libbpf: Use kernel sources instead of mirror
Date: Tue, 31 May 2022 16:41:00 +0000
Message-ID: <175622.patch.e3214f11a5f0@nixpkgs.nixlore.dev>
In-Reply-To: <175622@nixpkgs.nixlore.dev>
References: <175622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175622/commits/e3214f11a5f02e8710903a8906acbcade0d68ecb
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that the bpf library used with the linux kernel will be compatible.

This also avoids the error caused by installing linux headers taken
from the github mirror (which might not have been the same as the
installed kernel!).
---
 pkgs/os-specific/linux/libbpf/default.nix | 29 ++++++++---------------
 pkgs/top-level/all-packages.nix           |  2 +-
 pkgs/top-level/linux-kernels.nix          |  2 ++
 3 files changed, 13 insertions(+), 20 deletions(-)

diff --git a/pkgs/os-specific/linux/libbpf/default.nix b/pkgs/os-specific/linux/libbpf/default.nix
index cb2f4611fde0..23141090b709 100644
--- a/pkgs/os-specific/linux/libbpf/default.nix
+++ b/pkgs/os-specific/linux/libbpf/default.nix
@@ -1,7 +1,7 @@
-{ fetchFromGitHub
-, fetchpatch
+{ kernel
 , libelf
 , pkg-config
+, python3
 , stdenv
 , zlib
 , lib
@@ -9,29 +9,20 @@
 }:
 
 stdenv.mkDerivation rec {
-  pname = "libbpf";
-  version = "0.7.0";
+  inherit (kernel) src version;
 
-  src = fetchFromGitHub {
-    owner = "libbpf";
-    repo = "libbpf";
-    rev = "v${version}";
-    sha256 = "sha256-NFVJ8JquWVzu+QoaaOMzhnu6/IqdP1FPhtJFidXA4L4=";
-  };
+  pname = "libbpf";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [ pkg-config python3 ];
   buildInputs = [ libelf zlib ];
 
   enableParallelBuilding = true;
-  makeFlags = [ "PREFIX=$(out)" "-C src" ];
+  makeFlags = [ "prefix=$(out)" ];
 
-  passthru.tests = {
-    bpf = nixosTests.bpf;
-  };
+  passthru.tests = { inherit (nixosTests) bpf; };
 
-  postInstall = ''
-    # install linux's libbpf-compatible linux/btf.h
-    install -Dm444 include/uapi/linux/*.h -t $out/include/linux
+  preConfigure = ''
+    cd tools/lib/bpf
   '';
 
   # FIXME: Multi-output requires some fixes to the way the pkg-config file is
@@ -41,7 +32,7 @@ stdenv.mkDerivation rec {
   # outputs = [ "out" "dev" ];
 
   meta = with lib; {
-    description = "Upstream mirror of libbpf";
+    description = "Common eBPF ELF object loading operations.";
     homepage = "https://github.com/libbpf/libbpf";
     license = with licenses; [ lgpl21 /* or */ bsd2 ];
     maintainers = with maintainers; [ thoughtpolice vcunat saschagrunert martinetd ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1df7461b98de..4adde66507b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15100,7 +15100,7 @@ with pkgs;
 
   bump = callPackage ../development/tools/github/bump { };
 
-  libbpf = callPackage ../os-specific/linux/libbpf { };
+  libbpf = linuxPackages.libbpf;
 
   bpftools = callPackage ../os-specific/linux/bpftools { };
 
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index a55ecc2b51ee..640f3a0f61d6 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -402,6 +402,8 @@ in {
 
     kvmfr = callPackage ../os-specific/linux/kvmfr { };
 
+    libbpf = callPackage ../os-specific/linux/libbpf { };
+
     mba6x_bl = callPackage ../os-specific/linux/mba6x_bl { };
 
     mwprocapture = callPackage ../os-specific/linux/mwprocapture { };
