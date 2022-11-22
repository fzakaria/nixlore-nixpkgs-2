From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome.gnome-keyring: add a patch to fix 100% CPU usage regression
Date: Tue, 22 Nov 2022 07:36:21 +0000
Message-ID: <202315.patch.dab626bbc30f@nixpkgs.nixlore.dev>
In-Reply-To: <202315@nixpkgs.nixlore.dev>
References: <202315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202315/commits/dab626bbc30f2ec5a2f008c280c07a29ab4c736a
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch is adapted from one shared at upstream bugtracker[0]

References:
[0] https://gitlab.gnome.org/GNOME/glib/-/issues/2795#note_1584100

Fixes #202313
---
 .../gnome/core/gnome-keyring/default.nix      |  4 ++++
 .../gnome-keyring-100percent-cpu.patch        | 21 +++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/desktops/gnome/core/gnome-keyring/gnome-keyring-100percent-cpu.patch

diff --git a/pkgs/desktops/gnome/core/gnome-keyring/default.nix b/pkgs/desktops/gnome/core/gnome-keyring/default.nix
index 22a94de5e84d..65fec2654dad 100644
--- a/pkgs/desktops/gnome/core/gnome-keyring/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-keyring/default.nix
@@ -66,6 +66,10 @@ stdenv.mkDerivation rec {
   # - https://github.com/NixOS/nixpkgs/issues/51121
   doCheck = false;
 
+  patches = [
+    ./gnome-keyring-100percent-cpu.patch
+  ];
+
   postPatch = ''
     patchShebangs build
   '';
diff --git a/pkgs/desktops/gnome/core/gnome-keyring/gnome-keyring-100percent-cpu.patch b/pkgs/desktops/gnome/core/gnome-keyring/gnome-keyring-100percent-cpu.patch
new file mode 100644
index 000000000000..a8c0d5b241be
--- /dev/null
+++ b/pkgs/desktops/gnome/core/gnome-keyring/gnome-keyring-100percent-cpu.patch
@@ -0,0 +1,21 @@
+--- gnome-keyring-42.1/pam/gkr-pam-module.c.orig	2022-11-22 12:43:07.114557165 +0530
++++ gnome-keyring-42.1/pam/gkr-pam-module.c	2022-11-22 12:43:46.080649882 +0530
+@@ -378,7 +378,7 @@
+ 	}
+ 
+ 	/* Try valiantly to close unnecessary file descriptors */
+-	for (i = STDERR; i < 64; ++i)
++	for (i = STDERR + 1; i < 64; ++i)
+ 		close (i);
+ 	    
+ 	/* Close unnecessary file descriptors */
+--- gnome-keyring-42.1/daemon/gkd-main.c.orig	2022-11-22 12:42:18.482433965 +0530
++++ gnome-keyring-42.1/daemon/gkd-main.c	2022-11-22 12:42:40.758490397 +0530
+@@ -701,6 +701,7 @@
+ 	}
+ 
+ 	/* Here we are in the resulting daemon or background process. */
++	close( wakeup_fds[0] );
+ 	return wakeup_fds[1];
+ }
+ 
