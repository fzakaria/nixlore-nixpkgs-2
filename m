From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] xorg-xserver: fix build with LLVM libunwind
Date: Thu, 21 Sep 2023 22:35:22 +0000
Message-ID: <256590.patch.d057f765d756@nixpkgs.nixlore.dev>
In-Reply-To: <256590@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590/commits/d057f765d7565577720db2edec9816e52e87b0be
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/darwin/libunwind.patch | 53 ++++++++++++++++++++
 pkgs/servers/x11/xorg/overrides.nix          |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/servers/x11/xorg/darwin/libunwind.patch

diff --git a/pkgs/servers/x11/xorg/darwin/libunwind.patch b/pkgs/servers/x11/xorg/darwin/libunwind.patch
new file mode 100644
index 000000000000..af63f325d000
--- /dev/null
+++ b/pkgs/servers/x11/xorg/darwin/libunwind.patch
@@ -0,0 +1,53 @@
+diff -ur a/os/backtrace.c b/os/backtrace.c
+--- a/os/backtrace.c	2024-04-12 13:17:00.000000000 -0400
++++ b/os/backtrace.c	2024-05-17 21:02:02.049859348 -0400
+@@ -40,6 +40,40 @@
+ #endif
+ #include <dlfcn.h>
+ 
++static const char* unw_strerror(int error_code)
++{
++    switch (error_code) {
++    case UNW_ESUCCESS:
++        return "no error";
++    case UNW_EUNSPEC:
++        return "unspecified (general) error";
++    case UNW_ENOMEM:
++        return "out of memory";
++    case UNW_EBADREG:
++        return "bad register number";
++    case UNW_EREADONLYREG:
++        return "attempt to write read-only register";
++    case UNW_ESTOPUNWIND:
++        return "stop unwinding";
++    case UNW_EINVALIDIP:
++        return "invalid IP";
++    case UNW_EBADFRAME:
++        return "bad frame";
++    case UNW_EINVAL:
++        return "unsupported operation or bad value";
++    case UNW_EBADVERSION:
++        return "unwind info has unsupported version";
++    case UNW_ENOINFO:
++        return "no unwind info found";
++#if defined(_LIBUNWIND_TARGET_AARCH64) && !defined(_LIBUNWIND_IS_NATIVE_ONLY)
++    case UNW_ECROSSRASIGNING:
++        return "cross unwind with return address signing";
++#endif
++    default:
++        return "unknown error occurred";
++    }
++}
++
+ void
+ xorg_backtrace(void)
+ {
+@@ -53,7 +87,7 @@
+     const char *filename;
+     Dl_info dlinfo;
+ 
+-    pip.unwind_info = NULL;
++    pip.unwind_info = 0;
+     ret = unw_getcontext(&context);
+     if (ret) {
+         ErrorFSigSafe("unw_getcontext failed: %s [%d]\n", unw_strerror(ret),
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index a6d7d7e6a7f0..8033c0668fc6 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -864,6 +864,8 @@ self: super:
           })
           ./darwin/bundle_main.patch
           ./darwin/stub.patch
+          # Fixes incompatibility with LLVM libunwind
+          ./darwin/libunwind.patch
         ];
 
         postPatch = attrs.postPatch + ''
