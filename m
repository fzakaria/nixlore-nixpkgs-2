From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbsd.compat: don't use objcopy on Darwin
Date: Thu, 23 Sep 2021 01:06:15 +0000
Message-ID: <139051.patch.fe147512bec7@nixpkgs.nixlore.dev>
In-Reply-To: <139051@nixpkgs.nixlore.dev>
References: <139051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139051/commits/fe147512bec7de0a5f6a487ea296d63ccd188753
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

objcopy on Darwin is a tale of woe and misery. As far as I can tell,
the NetBSD toolchain wants to use it to strip a bunch of sections from
the files it's outputting, but this doesn't work properly, at least on
aarch64-darwin.

The GCC version of objcopy appears to know how to read and write Mach-O
files, but reads in the Mach-O 64-bit file and writes it in a Mach-O 32-bit
container, which later causes ld to barf when it tries to link against it.

The LLVM version of objcopy just explodes when it finds some unimplemented
load commands.

In any case, just dropping the `objcopy -x` invocation _seems_ harmless enough,
and gets netbsd.xinstall working, which should fix a bunch of Python packages.
---
 pkgs/os-specific/bsd/netbsd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
index 130bce8ad467..02293713259b 100644
--- a/pkgs/os-specific/bsd/netbsd/default.nix
+++ b/pkgs/os-specific/bsd/netbsd/default.nix
@@ -188,8 +188,6 @@ in lib.makeScopeWithSplicing
       bsdSetupHook netbsdSetupHook
       makeMinimal
       rsync
-    ] ++ lib.optionals stdenv.buildPlatform.isDarwin [
-      buildPackages.binutils
     ];
 
     buildInputs = with self; commonDeps;
@@ -204,6 +202,8 @@ in lib.makeScopeWithSplicing
       "TSORT=cat"
       # Can't process man pages yet
       "MKSHARE=no"
+    ] ++ lib.optionals stdenv.buildPlatform.isDarwin [
+      "OBJCOPY=echo"
     ];
     RENAME = "-D";
 
