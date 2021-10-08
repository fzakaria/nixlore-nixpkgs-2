From: "V" <v@anomalous.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libbpf: add BTF_KIND_FLOAT compatibility definition
Date: Fri, 08 Oct 2021 05:58:26 +0000
Message-ID: <140930.patch.78af684f91ec@nixpkgs.nixlore.dev>
In-Reply-To: <140930@nixpkgs.nixlore.dev>
References: <140930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140930/commits/78af684f91ecbb311a841ed33ef3fa7f14bf6c57
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nixpkgs/issues/140358
---
 pkgs/os-specific/linux/libbpf/default.nix     |  6 ++++
 ..._KIND_FLOAT-compatibility-definition.patch | 35 +++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/os-specific/linux/libbpf/libbpf-Add-BTF_KIND_FLOAT-compatibility-definition.patch

diff --git a/pkgs/os-specific/linux/libbpf/default.nix b/pkgs/os-specific/linux/libbpf/default.nix
index 3440404f1986..0a76157334e1 100644
--- a/pkgs/os-specific/linux/libbpf/default.nix
+++ b/pkgs/os-specific/linux/libbpf/default.nix
@@ -14,6 +14,12 @@ stdenv.mkDerivation rec {
     sha256 = "08mg5agd40qaz1hz5rqqhf0wgfna06f7l01z5v06y995xdmw2v9g";
   };
 
+  patches = [
+    # Adds a compatibility definition for BTF_KIND_FLOAT to allow files
+    # that pull in <bpf/btf.h> to compile with pre-5.13 kernel headers
+    ./libbpf-Add-BTF_KIND_FLOAT-compatibility-definition.patch
+  ];
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ libelf zlib ];
 
diff --git a/pkgs/os-specific/linux/libbpf/libbpf-Add-BTF_KIND_FLOAT-compatibility-definition.patch b/pkgs/os-specific/linux/libbpf/libbpf-Add-BTF_KIND_FLOAT-compatibility-definition.patch
new file mode 100644
index 000000000000..660babb4341c
--- /dev/null
+++ b/pkgs/os-specific/linux/libbpf/libbpf-Add-BTF_KIND_FLOAT-compatibility-definition.patch
@@ -0,0 +1,35 @@
+From caf46eef59f5607bdd72df9de4c0f089f0a0d435 Mon Sep 17 00:00:00 2001
+From: V <v@anomalous.eu>
+Date: Thu, 7 Oct 2021 15:47:35 +0200
+Subject: [PATCH] libbpf: Add BTF_KIND_FLOAT compatibility definition
+
+While libbpf is built against vendored kernel headers, packages
+depending on it use kernel headers provided by the system. Unless
+the system's kernel headers are sufficiently recent (5.13 or newer),
+BTF_KIND_FLOAT will not be defined, which breaks compilation when
+including <bpf/btf.h> due to the reference in btf_is_float(3).
+---
+ btf.h | 7 +++++++
+ 1 file changed, 7 insertions(+)
+
+diff --git a/btf.h b/btf.h
+index 4a711f9..315b907 100644
+--- a/btf.h
++++ b/btf.h
+@@ -9,6 +9,13 @@
+ #include <linux/btf.h>
+ #include <linux/types.h>
+ 
++/* Required when compiling against kernel headers predating this definition */
++#ifndef BTF_KIND_FLOAT
++# define BTF_KIND_FLOAT 16
++# define BTF_KIND_MAX BTF_KIND_FLOAT
++# define BTF_INFO_KIND(info) (((info) >> 24) & 0x1f)
++#endif
++
+ #include "libbpf_common.h"
+ 
+ #ifdef __cplusplus
+-- 
+2.33.0
+
