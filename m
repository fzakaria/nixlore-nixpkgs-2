From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.Tk: fetch debian patches to fix with clang 23
Date: Wed, 02 Dec 2026 19:39:08 +0000
Message-ID: <596774.patch.67578c0c26b2@nixpkgs.nixlore.dev>
In-Reply-To: <596774@nixpkgs.nixlore.dev>
References: <596774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596774/commits/67578c0c26b2679a3bdbc2d939b5ffc65411d91d
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

despite being intended for gcc, these debian patches fix the build of
some of the ancient code here with clang 23.

frankly, the state of upstream maintenance is rather concerning, but not
sure we can do much about that right now.
---
 pkgs/top-level/perl-packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 8133bd6a7e02..fc81416988df 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -37676,6 +37676,21 @@ with self;
       # Fix failing configure test due to implicit int return value of main, which results
       # in an error with clang 16.
       ../development/perl-modules/tk-configure-implicit-int-fix.patch
+      # Fix build with Clang 23.
+      (fetchDebianPatch {
+        pname = "perl-tk";
+        version = "1:804.036+git20260828+dfsg";
+        debianRevision = "1";
+        patch = "80-Fix-STRLEN-vs-int-pointer-confusion-in-Tcl_GetByteAr.patch";
+        hash = "sha256-ShNX7PF31c0OpCfatOygr0bS//4ioaXb1zsscoY4dYE=";
+      })
+      (fetchDebianPatch {
+        pname = "perl-tk";
+        version = "1:804.036+git20260828+dfsg";
+        debianRevision = "1";
+        patch = "gcc-14.patch";
+        hash = "sha256-9Zp8XBNQg91fXc+bkD/46lgnqdjqHSIZrpAEXlVweYw=";
+      })
     ];
     postPatch = ''
       substituteInPlace pTk/mTk/additions/imgWindow.c \
