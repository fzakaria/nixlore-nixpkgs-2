From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bump minver.nix to 2.8
Date: Sun, 27 Nov 2022 22:44:11 +0000
Message-ID: <203361.patch.e075e71485ac@nixpkgs.nixlore.dev>
In-Reply-To: <203361@nixpkgs.nixlore.dev>
References: <203361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203361/commits/e075e71485acb1f1f61e487b3ad545a57c122c6f
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source for the quote is at https://github.com/NixOS/nixpkgs/pull/89308#issuecomment-638795785
edolstra> ... I think in the past our rule was it should be possible to evaluate Nixpkgs using the Nix version from the previous NixOS release...
---
 lib/minver.nix                                             | 5 +++--
 nixos/doc/manual/from_md/release-notes/rl-2305.section.xml | 6 ++++++
 nixos/doc/manual/release-notes/rl-2305.section.md          | 2 ++
 3 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/lib/minver.nix b/lib/minver.nix
index 507d45bba4dc..42ff28525956 100644
--- a/lib/minver.nix
+++ b/lib/minver.nix
@@ -1,2 +1,3 @@
-# Expose the minimum required version for evaluating Nixpkgs
-"2.3"
+# Expose the minimum required version for evaluating Nixpkgs.
+# It should be possible to evaluate Nixpkgs using the default Nix version from the previous NixOS release.
+"2.8"
diff --git a/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
index de8a830b0209..8ff7045f0cca 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
@@ -42,6 +42,12 @@
   <section xml:id="sec-release-23.05-incompatibilities">
     <title>Backward Incompatibilities</title>
     <itemizedlist>
+      <listitem>
+        <para>
+          The minimum version of Nix required to evaluate Nixpkgs is now
+          2.8.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <literal>carnix</literal> and <literal>cratesIO</literal> has
diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index 049a620eb455..f1a1c1381930 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -22,6 +22,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- The minimum version of Nix required to evaluate Nixpkgs is now 2.8.
+
 - `carnix` and `cratesIO` has been removed due to being unmaintained, use alternatives such as [naersk](https://github.com/nix-community/naersk) and [crate2nix](https://github.com/kolloch/crate2nix) instead.
 
 - The EC2 image module no longer fetches instance metadata in stage-1. This results in a significantly smaller initramfs, since network drivers no longer need to be included, and faster boots, since metadata fetching can happen in parallel with startup of other services.
