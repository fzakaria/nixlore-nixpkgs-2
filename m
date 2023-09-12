From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] freebsd.locales: init, missing subsetting
Date: Tue, 12 Sep 2023 18:30:04 +0000
Message-ID: <254801.patch.9621fdbde47a@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/9621fdbde47a0a7bae040b3bb0fe7014cb89948b
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/default.nix   |  1 +
 pkgs/os-specific/bsd/freebsd/localedef.nix |  2 +-
 pkgs/os-specific/bsd/freebsd/locales.nix   | 32 ++++++++++++++++++++++
 3 files changed, 34 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/os-specific/bsd/freebsd/locales.nix

diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index ff6ee0ba19c3..a2b007fb2e6a 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -91,6 +91,7 @@ lib.makeScope newScope (self: with self; { inherit stdenv;
   libexecinfo = callPackage ./libexecinfo.nix {};
   localedef = callPackage ./localedef.nix {};
   locale = callPackage ./locale.nix {};
+  locales = callPackage ./locales.nix {};
   config = callPackage ./config.nix {};
   libsbuf = callPackage ./libsbuf.nix {};
   file2c = callPackage ./file2c.nix {};
diff --git a/pkgs/os-specific/bsd/freebsd/localedef.nix b/pkgs/os-specific/bsd/freebsd/localedef.nix
index 47d6bb7d3e3b..3d8dc0e1554e 100644
--- a/pkgs/os-specific/bsd/freebsd/localedef.nix
+++ b/pkgs/os-specific/bsd/freebsd/localedef.nix
@@ -15,7 +15,7 @@ mkDerivation ({
   buildInputs = [];
 
   preBuild = lib.optionalString (!stdenv.hostPlatform.isFreeBSD) ''
-    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${compat}/include -D__unused= -D__pure= -D_WCHAR_T -Dwchar_t=short -Wno-strict-aliasing"
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${compat}/include -D__unused= -D__pure= -D_WCHAR_T -Dwchar_t=int -Wno-strict-aliasing"
     export NIX_LDFLAGS="$NIX_LDFLAGS -L${compat}/lib"
   '';
 
diff --git a/pkgs/os-specific/bsd/freebsd/locales.nix b/pkgs/os-specific/bsd/freebsd/locales.nix
new file mode 100644
index 000000000000..d7d4323e1add
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/locales.nix
@@ -0,0 +1,32 @@
+{ mkDerivation, lib, hostVersion, buildFreebsd, buildPackages, symlinkJoin,
+allLocales ? true, locales ? [ "en_US.UTF-8" ], ... }:
+let
+  build = name: needsLocaledef: mkDerivation {
+    path = "share/${name}";
+
+    extraPaths = lib.optional needsLocaledef "tools/tools/locale/etc/final-maps" ;
+    nativeBuildInputs = [
+      buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
+      buildFreebsd.bmakeMinimal  # TODO bmake??
+      buildFreebsd.install buildFreebsd.tsort buildFreebsd.lorder buildPackages.mandoc buildPackages.groff #statHook
+    ] ++ lib.optional needsLocaledef buildFreebsd.localedef;
+  };
+  directories = {
+    colldef = true;
+    colldef_unicode = true;
+    ctypedef = true;
+    monetdef = false;
+    monetdef_unicode = false;
+    msgdef = false;
+    msgdef_unicode = false;
+    numericdef = false;
+    numericdef_unicode = false;
+    timedef = false;
+  };
+in
+symlinkJoin {
+  name = "freebsd-locales";
+  version = hostVersion;
+
+  paths = lib.mapAttrsToList build directories;
+}
