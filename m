From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxHeaders: fix missing include in swab.h
Date: Tue, 07 Dec 2021 04:29:51 +0000
Message-ID: <149243.patch.e311c418c5a6@nixpkgs.nixlore.dev>
In-Reply-To: <149243@nixpkgs.nixlore.dev>
References: <149243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149243/commits/e311c418c5a6fe3d2ce178baded9fdf44ecc7f2d
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch has not been upstreamed but is
being used by gentoo and alpine.

Fixes pkgsMusl.libbpf
---
 pkgs/os-specific/linux/kernel-headers/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
index 27428b37284d..c53965f1a835 100644
--- a/pkgs/os-specific/linux/kernel-headers/default.nix
+++ b/pkgs/os-specific/linux/kernel-headers/default.nix
@@ -90,6 +90,13 @@ in {
       };
       patches = [
          ./no-relocs.patch # for building x86 kernel headers on non-ELF platforms
+
+        # https://bugs.gentoo.org/791364
+        (fetchurl {
+          name = "Use-stddefs.h-instead-of-compiler.h.patch";
+          url = "https://gitweb.gentoo.org/proj/musl.git/plain/sys-kernel/linux-headers/files/0001-Use-stddefs.h-instead-of-compiler.h.patch?id=e9a03616c762b689a02860e17347eb484d14addf";
+          sha256 = "sha256-ei1qKOtQNvtUGIAX1hiq53EkYqq6m11QIrgmoChTcQ8=";
+        })
       ];
     };
 }
