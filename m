From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ghc8107: Add flag to fix C++ exceptions on darwin
Date: Fri, 24 Dec 2021 20:22:25 +0000
Message-ID: <152037.patch.ae6b33ad265a@nixpkgs.nixlore.dev>
In-Reply-To: <152037@nixpkgs.nixlore.dev>
References: <152037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152037/commits/ae6b33ad265a1004dcf4ad2e11bde46ad8408176
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/8.10.7.nix     |  4 ++
 .../compilers/ghc/add-fcompact-unwind.patch   | 68 +++++++++++++++++++
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/compilers/ghc/add-fcompact-unwind.patch

diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
index 40b57223fa1d..4f2573dfe320 100644
--- a/pkgs/development/compilers/ghc/8.10.7.nix
+++ b/pkgs/development/compilers/ghc/8.10.7.nix
@@ -212,6 +212,10 @@ stdenv.mkDerivation (rec {
       url = "https://gitlab.haskell.org/ghc/ghc/-/commit/97d0b0a367e4c6a52a17c3299439ac7de129da24.patch";
       sha256 = "0r4zjj0bv1x1m2dgxp3adsf2xkr94fjnyj1igsivd9ilbs5ja0b5";
     })
+
+    # Add flag to fix C++ exceptions on darwin
+    # https://gitlab.haskell.org/ghc/ghc/-/merge_requests/7247
+    ./add-fcompact-unwind.patch
   ];
 
   postPatch = "patchShebangs .";
diff --git a/pkgs/development/compilers/ghc/add-fcompact-unwind.patch b/pkgs/development/compilers/ghc/add-fcompact-unwind.patch
new file mode 100644
index 000000000000..cc2c457e1181
--- /dev/null
+++ b/pkgs/development/compilers/ghc/add-fcompact-unwind.patch
@@ -0,0 +1,68 @@
+commit e11f194f6765756df19e39e501bdc420d278848a
+Author: Robert Hensing <robert@roberthensing.nl>
+Date:   Fri Dec 24 14:52:35 2021 +0100
+
+    Add -fcompact-unwind
+
+diff --git a/compiler/main/DriverPipeline.hs b/compiler/main/DriverPipeline.hs
+index 1bc08779cc..b85a2f87d7 100644
+--- a/compiler/main/DriverPipeline.hs
++++ b/compiler/main/DriverPipeline.hs
+@@ -1850,7 +1850,8 @@ linkBinary' staticLink dflags o_files dep_packages = do
+                       -- like
+                       --     ld: warning: could not create compact unwind for .LFB3: non-standard register 5 being saved in prolog
+                       -- on x86.
+-                      ++ (if toolSettings_ldSupportsCompactUnwind toolSettings' &&
++                      ++ (if not (gopt Opt_CompactUnwind dflags) &&
++                             toolSettings_ldSupportsCompactUnwind toolSettings' &&
+                              not staticLink &&
+                              (platformOS platform == OSDarwin) &&
+                              case platformArch platform of
+diff --git a/compiler/main/DynFlags.hs b/compiler/main/DynFlags.hs
+index d222b3b6de..e8c766f6e1 100644
+--- a/compiler/main/DynFlags.hs
++++ b/compiler/main/DynFlags.hs
+@@ -644,6 +644,7 @@ data GeneralFlag
+    | Opt_Ticky_Dyn_Thunk
+    | Opt_RPath
+    | Opt_RelativeDynlibPaths
++   | Opt_CompactUnwind               -- ^ @-fcompact-unwind@
+    | Opt_Hpc
+    | Opt_FlatCache
+    | Opt_ExternalInterpreter
+@@ -3145,6 +3146,13 @@ dynamic_flags_deps = [
+                   return dflags
+           else return (gopt_set dflags Opt_SplitSections)))
+ 
++  , make_ord_flag defGhcFlag "fcompact-unwind"
++      (noArgM (\dflags -> do
++        if platformOS (targetPlatform dflags) == OSDarwin
++          then return (gopt_set dflags Opt_CompactUnwind)
++          else do addWarn "-compact-unwind is only implemented by the darwin platform. Ignoring."
++                  return dflags))
++
+         -------- ghc -M -----------------------------------------------------
+   , make_ord_flag defGhcFlag "dep-suffix"              (hasArg addDepSuffix)
+   , make_ord_flag defGhcFlag "dep-makefile"            (hasArg setDepMakefile)
+diff --git a/docs/users_guide/phases.rst b/docs/users_guide/phases.rst
+index e6dcb1dbd0..926591bac9 100644
+--- a/docs/users_guide/phases.rst
++++ b/docs/users_guide/phases.rst
+@@ -1264,3 +1264,17 @@ for example).
+     that do runtime dynamic linking, where code dynamically linked in
+     the future might require the value of a CAF that would otherwise
+     be garbage-collected.
++
++.. ghc-flag:: -fcompact-unwind
++    :shortdesc: Instruct the linker to produce a `__compact_unwind` section.
++    :type: dynamic
++    :category: linking
++
++    :since: 8.10
++
++    This instructs the linker to produce an executable that supports Apple's
++    compact unwinding sections. These are used by C++ and Objective-C code
++    to unwind the stack when an exception occurs.
++
++    In theory, the older `__eh_frame` section should also be usable for this
++    purpose, but this does not always work.
