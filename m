From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: set groff mdoc os registers properly
Date: Fri, 03 Feb 2023 05:57:05 +0000
Message-ID: <214307.patch.96278e6506fd@nixpkgs.nixlore.dev>
In-Reply-To: <214307@nixpkgs.nixlore.dev>
References: <214307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214307/commits/96278e6506fd47bf72cda13c291e4e62e8ca7d9c
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the nixpkgs site-tmac sets doc-default-operating-system and
doc-volume-operating-system to Nixpkgs, which is mostly correct but
somewhat confusing for Nix*OS* manpages. luckily the previous dance was
overly complicated and we can instead just change the registers
differently if we detect a nixpkgs groff. this also means we can use
plain `.Os` without hard-coding the os as detected by mandoc.
---
 nixos/doc/manual/manpages/nixos-build-vms.8       | 12 +++++++-----
 nixos/doc/manual/manpages/nixos-enter.8           | 12 +++++++-----
 nixos/doc/manual/manpages/nixos-generate-config.8 | 12 +++++++-----
 nixos/doc/manual/manpages/nixos-install.8         | 12 +++++++-----
 nixos/doc/manual/manpages/nixos-option.8          | 12 +++++++-----
 nixos/doc/manual/manpages/nixos-rebuild.8         | 14 ++++++++------
 nixos/doc/manual/manpages/nixos-version.8         | 12 +++++++-----
 7 files changed, 50 insertions(+), 36 deletions(-)

diff --git a/nixos/doc/manual/manpages/nixos-build-vms.8 b/nixos/doc/manual/manpages/nixos-build-vms.8
index abf06b5dd596..7f5adf0d1dd1 100644
--- a/nixos/doc/manual/manpages/nixos-build-vms.8
+++ b/nixos/doc/manual/manpages/nixos-build-vms.8
@@ -1,10 +1,12 @@
 .Dd January 1, 1980
 .\" nixpkgs groff will use Nixpkgs as the OS in the title by default, taking it from
-.\" doc-default-operating-system. mandoc doesn't have this register set by default,
-.\" so we can use it as a groff/mandoc switch.
-.ie ddoc-default-operating-system .Dt nixos-build-vms \&8 "NixOS System Manager's Manual"
-.el .Dt nixos-build-vms 8
-.Os NixOS
+.\" doc-{default,volume}-operating-system, while mandoc correctly uses NixOS on NixOS.
+.if '\*[doc-default-operating-system]'Nixpkgs' \{\
+.  ds doc-default-operating-system NixOS
+.  ds doc-volume-operating-system NixOS
+.\}
+.Dt nixos-build-vms 8
+.Os
 .Sh NAME
 .Nm nixos-build-vms
 .Nd build a network of virtual machines from a network of NixOS configurations
diff --git a/nixos/doc/manual/manpages/nixos-enter.8 b/nixos/doc/manual/manpages/nixos-enter.8
index bc8df31e5f2d..f03f9838bf2e 100644
--- a/nixos/doc/manual/manpages/nixos-enter.8
+++ b/nixos/doc/manual/manpages/nixos-enter.8
@@ -1,10 +1,12 @@
 .Dd January 1, 1980
 .\" nixpkgs groff will use Nixpkgs as the OS in the title by default, taking it from
-.\" doc-default-operating-system. mandoc doesn't have this register set by default,
-.\" so we can use it as a groff/mandoc switch.
-.ie ddoc-default-operating-system .Dt nixos-enter \&8 "NixOS System Manager's Manual"
-.el .Dt nixos-enter 8
-.Os NixOS
+.\" doc-{default,volume}-operating-system, while mandoc correctly uses NixOS on NixOS.
+.if '\*[doc-default-operating-system]'Nixpkgs' \{\
+.  ds doc-default-operating-system NixOS
+.  ds doc-volume-operating-system NixOS
+.\}
+.Dt nixos-enter 8
+.Os
 .Sh NAME
 .Nm nixos-enter
 .Nd run a command in a NixOS chroot environment
diff --git a/nixos/doc/manual/manpages/nixos-generate-config.8 b/nixos/doc/manual/manpages/nixos-generate-config.8
index 8b9bb4d42483..7b795cb7e67d 100644
--- a/nixos/doc/manual/manpages/nixos-generate-config.8
+++ b/nixos/doc/manual/manpages/nixos-generate-config.8
@@ -1,10 +1,12 @@
 .Dd January 1, 1980
 .\" nixpkgs groff will use Nixpkgs as the OS in the title by default, taking it from
-.\" doc-default-operating-system. mandoc doesn't have this register set by default,
-.\" so we can use it as a groff/mandoc switch.
-.ie ddoc-default-operating-system .Dt nixos-generate-config \&8 "NixOS System Manager's Manual"
-.el .Dt nixos-generate-config 8
-.Os NixOS
+.\" doc-{default,volume}-operating-system, while mandoc correctly uses NixOS on NixOS.
+.if '\*[doc-default-operating-system]'Nixpkgs' \{\
+.  ds doc-default-operating-system NixOS
+.  ds doc-volume-operating-system NixOS
+.\}
+.Dt nixos-generate-config 8
+.Os
 .Sh NAME
 .Nm nixos-generate-config
 .Nd generate NixOS configuration modules
diff --git a/nixos/doc/manual/manpages/nixos-install.8 b/nixos/doc/manual/manpages/nixos-install.8
index dc0a5da275d8..8fb6bbd3f5b5 100644
--- a/nixos/doc/manual/manpages/nixos-install.8
+++ b/nixos/doc/manual/manpages/nixos-install.8
@@ -1,10 +1,12 @@
 .Dd January 1, 1980
 .\" nixpkgs groff will use Nixpkgs as the OS in the title by default, taking it from
-.\" doc-default-operating-system. mandoc doesn't have this register set by default,
-.\" so we can use it as a groff/mandoc switch.
-.ie ddoc-default-operating-system .Dt nixos-install \&8 "NixOS System Manager's Manual"
-.el .Dt nixos-install 8
-.Os NixOS
+.\" doc-{default,volume}-operating-system, while mandoc correctly uses NixOS on NixOS.
+.if '\*[doc-default-operating-system]'Nixpkgs' \{\
+.  ds doc-default-operating-system NixOS
+.  ds doc-volume-operating-system NixOS
+.\}
+.Dt nixos-install 8
+.Os
 .Sh NAME
 .Nm nixos-install
 .Nd install bootloader and NixOS
diff --git a/nixos/doc/manual/manpages/nixos-option.8 b/nixos/doc/manual/manpages/nixos-option.8
index 79cc113cfaf2..37331c45fee4 100644
--- a/nixos/doc/manual/manpages/nixos-option.8
+++ b/nixos/doc/manual/manpages/nixos-option.8
@@ -1,10 +1,12 @@
 .Dd January 1, 1980
 .\" nixpkgs groff will use Nixpkgs as the OS in the title by default, taking it from
-.\" doc-default-operating-system. mandoc doesn't have this register set by default,
-.\" so we can use it as a groff/mandoc switch.
-.ie ddoc-default-operating-system .Dt nixos-option \&8 "NixOS System Manager's Manual"
-.el .Dt nixos-option 8
-.Os NixOS
+.\" doc-{default,volume}-operating-system, while mandoc correctly uses NixOS on NixOS.
+.if '\*[doc-default-operating-system]'Nixpkgs' \{\
+.  ds doc-default-operating-system NixOS
+.  ds doc-volume-operating-system NixOS
+.\}
+.Dt nixos-option 8
+.Os
 .Sh NAME
 .Nm nixos-option
 .Nd inspect a NixOS configuration
diff --git a/nixos/doc/manual/manpages/nixos-rebuild.8 b/nixos/doc/manual/manpages/nixos-rebuild.8
index 8ff59d6da9cf..8854e776b211 100644
--- a/nixos/doc/manual/manpages/nixos-rebuild.8
+++ b/nixos/doc/manual/manpages/nixos-rebuild.8
@@ -1,10 +1,12 @@
 .Dd January 1, 1980
-.\" nixpkgs groff will use Nixpkgs the OS in the title by default, taking it from
-.\" doc-default-operating-system. mandoc doesn't have this register set by default,
-.\" so we can use it as a groff/mandoc switch.
-.ie ddoc-default-operating-system .Dt nixos-rebuild \&8 "NixOS System Manager's Manual"
-.el .Dt nixos-rebuild 8
-.Os NixOS
+.\" nixpkgs groff will use Nixpkgs as the OS in the title by default, taking it from
+.\" doc-{default,volume}-operating-system, while mandoc correctly uses NixOS on NixOS.
+.if '\*[doc-default-operating-system]'Nixpkgs' \{\
+.  ds doc-default-operating-system NixOS
+.  ds doc-volume-operating-system NixOS
+.\}
+.Dt nixos-rebuild 8
+.Os
 .Sh NAME
 .Nm nixos-rebuild
 .Nd reconfigure a NixOS machine
diff --git a/nixos/doc/manual/manpages/nixos-version.8 b/nixos/doc/manual/manpages/nixos-version.8
index 980ee8b1f49e..c3f91b90d9bc 100644
--- a/nixos/doc/manual/manpages/nixos-version.8
+++ b/nixos/doc/manual/manpages/nixos-version.8
@@ -1,10 +1,12 @@
 .Dd January 1, 1980
 .\" nixpkgs groff will use Nixpkgs as the OS in the title by default, taking it from
-.\" doc-default-operating-system. mandoc doesn't have this register set by default,
-.\" so we can use it as a groff/mandoc switch.
-.ie ddoc-default-operating-system .Dt nixos-version \&8 "NixOS System Manager's Manual"
-.el .Dt nixos-version 8
-.Os NixOS
+.\" doc-{default,volume}-operating-system, while mandoc correctly uses NixOS on NixOS.
+.if '\*[doc-default-operating-system]'Nixpkgs' \{\
+.  ds doc-default-operating-system NixOS
+.  ds doc-volume-operating-system NixOS
+.\}
+.Dt nixos-version 8
+.Os
 .Sh NAME
 .Nm nixos-version
 .Nd show the NixOS version
