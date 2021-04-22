From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbsd.libterminfo: fix build
Date: Thu, 22 Apr 2021 15:49:53 +0000
Message-ID: <120227.patch.caf1814a6f1e@nixpkgs.nixlore.dev>
In-Reply-To: <120227@nixpkgs.nixlore.dev>
References: <120227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120227/commits/caf1814a6f1e3fd8476e89b2c59818ed1d21156c
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested building netbsd.libterminfo and
pkgsCross.x86_64-netbsd.netbsd.libterminfo from x86_64-linux.
---
 pkgs/os-specific/bsd/netbsd/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
index d461a3e62f31..b3af26008758 100644
--- a/pkgs/os-specific/bsd/netbsd/default.nix
+++ b/pkgs/os-specific/bsd/netbsd/default.nix
@@ -510,12 +510,19 @@ let
     path = "lib/libterminfo";
     version = "8.0";
     sha256 = "14gp0d6fh6zjnbac2yjhyq5m6rca7gm6q1s9gilhzpdgl9m7vb9r";
+    nativeBuildInputs = [
+      makeMinimal install tsort lorder mandoc statHook nbperf tic
+    ];
     buildInputs = [ compat ];
+    SHLIBINSTALLDIR = "$(out)/lib";
     postPatch = ''
       substituteInPlace term.c --replace /usr/share $out/share
       substituteInPlace setupterm.c \
         --replace '#include <curses.h>' 'void use_env(bool);'
     '';
+    postBuild = ''
+      make -C $NETBSDSRCDIR/share/terminfo BINDIR=$out/share
+    '';
     postInstall = ''
       make -C $NETBSDSRCDIR/share/terminfo BINDIR=$out/share install
     '';
