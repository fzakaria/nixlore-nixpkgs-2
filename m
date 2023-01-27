From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `catboost` does not build
Date: Fri, 27 Jan 2023 02:08:22 +0000
Message-ID: <212875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212875
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`catboost` has a Nix patch that doesn't apply. We can update the patch in the obvious-but-not-enough way with 

```diff
diff --git a/pkgs/development/python-modules/catboost/nix-support.patch b/pkgs/development/python-modules/catboost/nix-support.patch
index b8294420e09..aba93812f25 100644
--- a/pkgs/development/python-modules/catboost/nix-support.patch
+++ b/pkgs/development/python-modules/catboost/nix-support.patch
@@ -28,13 +28,13 @@ index fe9251a21f..86b880c5d0 100644
              'SOURCE_ROOT=' + topsrc_dir,
          ]
 diff --git a/make/python2.CLANG12-LINUX-X86_64.makefile b/make/python2.CLANG12-LINUX-X86_64.makefile
-index b49a36fb3f..33996af995 100644
+index d90fda7541..dc239e50d0 100644
 --- a/make/python2.CLANG12-LINUX-X86_64.makefile
 +++ b/make/python2.CLANG12-LINUX-X86_64.makefile
-@@ -4,31 +4,6 @@ BUILD_ROOT = $(shell pwd)
+@@ -3,30 +3,6 @@ MAKEFLAGS += --no-builtin-rules
+ BUILD_ROOT = $(shell pwd)
  SOURCE_ROOT = $(shell pwd)
  PYTHON = $(shell which python)
- 
 -ifneq ($(MAKECMDGOALS),help)
 -define _CC_TEST
 -__clang_major__ __clang_minor__
@@ -47,7 +47,6 @@ index b49a36fb3f..33996af995 100644
 -    $(error clang 12.0 is required)
 -endif
 -endif
--
 -ifneq ($(MAKECMDGOALS),help)
 -define _CXX_TEST
 -__clang_major__ __clang_minor__
@@ -60,17 +59,17 @@ index b49a36fb3f..33996af995 100644
 -    $(error clang 12.0 is required)
 -endif
 -endif
- 
- 
  all\
+         ::\
+         $(BUILD_ROOT)/catboost/python-package/catboost/_catboost.so\
 diff --git a/make/python2.CUDA.CLANG12-LINUX-X86_64.makefile b/make/python2.CUDA.CLANG12-LINUX-X86_64.makefile
-index 82935b297e..093cc86532 100644
+index b274ca47fc..85dc2496d7 100644
 --- a/make/python2.CUDA.CLANG12-LINUX-X86_64.makefile
 +++ b/make/python2.CUDA.CLANG12-LINUX-X86_64.makefile
-@@ -4,31 +4,6 @@ BUILD_ROOT = $(shell pwd)
+@@ -3,30 +3,6 @@ MAKEFLAGS += --no-builtin-rules
+ BUILD_ROOT = $(shell pwd)
  SOURCE_ROOT = $(shell pwd)
  PYTHON = $(shell which python)
- 
 -ifneq ($(MAKECMDGOALS),help)
 -define _CC_TEST
 -__clang_major__ __clang_minor__
@@ -83,7 +82,6 @@ index 82935b297e..093cc86532 100644
 -    $(error clang 12.0 is required)
 -endif
 -endif
--
 -ifneq ($(MAKECMDGOALS),help)
 -define _CXX_TEST
 -__clang_major__ __clang_minor__
@@ -96,17 +94,17 @@ index 82935b297e..093cc86532 100644
 -    $(error clang 12.0 is required)
 -endif
 -endif
- 
- 
  all\
+         ::\
+         $(BUILD_ROOT)/catboost/python-package/catboost/_catboost.so\
 diff --git a/make/python3.CLANG12-LINUX-X86_64.makefile b/make/python3.CLANG12-LINUX-X86_64.makefile
-index 1c5d646ae4..6c091fbe17 100644
+index 251effb2b8..0bd95ca730 100644
 --- a/make/python3.CLANG12-LINUX-X86_64.makefile
 +++ b/make/python3.CLANG12-LINUX-X86_64.makefile
-@@ -4,31 +4,6 @@ BUILD_ROOT = $(shell pwd)
+@@ -3,30 +3,6 @@ MAKEFLAGS += --no-builtin-rules
+ BUILD_ROOT = $(shell pwd)
  SOURCE_ROOT = $(shell pwd)
  PYTHON = $(shell which python)
- 
 -ifneq ($(MAKECMDGOALS),help)
 -define _CC_TEST
 -__clang_major__ __clang_minor__
@@ -119,7 +117,6 @@ index 1c5d646ae4..6c091fbe17 100644
 -    $(error clang 12.0 is required)
 -endif
 -endif
--
 -ifneq ($(MAKECMDGOALS),help)
 -define _CXX_TEST
 -__clang_major__ __clang_minor__
@@ -132,17 +129,17 @@ index 1c5d646ae4..6c091fbe17 100644
 -    $(error clang 12.0 is required)
 -endif
 -endif
- 
- 
  all\
+         ::\
+         $(BUILD_ROOT)/catboost/python-package/catboost/_catboost.so\
 diff --git a/make/python3.CUDA.CLANG12-LINUX-X86_64.makefile b/make/python3.CUDA.CLANG12-LINUX-X86_64.makefile
-index fcdb75a719..4e1dbc3cd7 100644
+index 91e6c6b0b1..ab5c0a75d1 100644
 --- a/make/python3.CUDA.CLANG12-LINUX-X86_64.makefile
 +++ b/make/python3.CUDA.CLANG12-LINUX-X86_64.makefile
-@@ -4,31 +4,6 @@ BUILD_ROOT = $(shell pwd)
+@@ -3,30 +3,6 @@ MAKEFLAGS += --no-builtin-rules
+ BUILD_ROOT = $(shell pwd)
  SOURCE_ROOT = $(shell pwd)
  PYTHON = $(shell which python)
- 
 -ifneq ($(MAKECMDGOALS),help)
 -define _CC_TEST
 -__clang_major__ __clang_minor__
@@ -155,7 +152,6 @@ index fcdb75a719..4e1dbc3cd7 100644
 -    $(error clang 12.0 is required)
 -endif
 -endif
--
 -ifneq ($(MAKECMDGOALS),help)
 -define _CXX_TEST
 -__clang_major__ __clang_minor__
@@ -168,6 +164,9 @@ index fcdb75a719..4e1dbc3cd7 100644
 -    $(error clang 12.0 is required)
 -endif
 -endif
- 
- 
  all\
+         ::\
+         $(BUILD_ROOT)/catboost/python-package/catboost/_catboost.so\
+-- 
+2.39.0
+
-- 
2.39.0

```

but this produces a failing build.

### Steps To Reproduce
`python3.withPackages (ps: with ps; [ catboost ])`

with the above patch.

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@PlushBeaver @mweinelt @pbsds 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.8, NixOS, 23.05 (Stoat), 23.05.20230126.e39a949`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212875
