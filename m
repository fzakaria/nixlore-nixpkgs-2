From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] RFC: enable split-object compilation for static build
Date: Sun, 17 Jan 2021 17:19:24 +0000
Message-ID: <109652.patch.dfea9671509f@nixpkgs.nixlore.dev>
In-Reply-To: <109652@nixpkgs.nixlore.dev>
References: <109652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109652/commits/dfea9671509f9535b0a061880222387c53f505ac
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Create new adapter that passes extra flags through NIX_CFLAGS_COMPILE
and NIX_CFLAGS_LINK that instruct linker to eliminate unused symbols (as
opposed to unused objects).

Disk usage save varies greatly: pkgsStatic.mmh won a lot (9.4Mb -> 8.2Mb),
pkgsStatic.coreutils improvement is around 10Kb out of 9Mb.

This patch is imperfect and does not seem to cause rebuild of musl libc,
so improvement may be bigger. Another problem is that it breaks packages
that seems to do partial linkage, e.g busybox:

    GEN     include/applet_tables.h include/NUM_APPLETS.h
    HOSTCC  applets/usage_pod
    CC      applets/applets.o
    LD      applets/built-in.o
  /nix/store/f7b0y2q80kgnqjkjmh7cng048wsy6mw9-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_6
4-unknown-linux-musl-ld: gc-sections requires either an entry or an undefined symbol
  collect2: error: ld returned 1 exit status
  make[1]: *** [scripts/Makefile.build:264: applets/built-in.o] Error 1
  make: *** [Makefile:372: applets_dir] Error 2

So I am looking for advice where and how to apply these changes.
---
 pkgs/stdenv/adapters.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 971be95e935d..28125f72e432 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -122,6 +122,20 @@ rec {
     # ++ lib.optional (stdenv.hostPlatform.libc == "glibc") ((lib.flip overrideInStdenv) [ self.stdenv.glibc.static ])
   );
 
+  # Make compiler output object file in format that allows linker to
+  # only pick symbols it needs. By default, object file in static
+  # library is included fully if it provides at least one symbol
+  # required.
+  makeSplitObjects = stdenv: stdenv //
+    {
+      mkDerivation = args: stdenv.mkDerivation (args // {
+        NIX_CFLAGS_COMPILE = (args.NIX_CFLAGS_COMPILE or "")
+          + " -ffunction-sections -fdata-sections ";
+         NIX_CFLAGS_LINK = (args.NIX_CFLAGS_LINK or "")
+           + " -Wl,--gc-sections ";
+      });
+    };
+
 
   /* Modify a stdenv so that all buildInputs are implicitly propagated to
      consuming derivations
