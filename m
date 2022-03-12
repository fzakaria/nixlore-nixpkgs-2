From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] changelog: Add note about deprecation
Date: Sat, 12 Mar 2022 06:19:44 +0000
Message-ID: <163766.patch.eaaa317d28f3@nixpkgs.nixlore.dev>
In-Reply-To: <163766@nixpkgs.nixlore.dev>
References: <163766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163766/commits/eaaa317d28f318fe38dc2be1c7bed156a0079c99
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2205.section.xml       | 13 +++++++++++++
 nixos/doc/manual/release-notes/rl-2205.section.md   |  3 +++
 2 files changed, 16 insertions(+)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index 9cf27e56827a..af77e0e8495e 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -1218,6 +1218,19 @@
           credential managers / keychain libraries).
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <literal>buildDunePackage</literal> now defaults to using Dune
+          2 and the option <literal>useDune2</literal> is therefore
+          deprecated and a warning has been added. In its place
+          <literal>useDune1</literal> is added for packages that doesn’t
+          work with Dune 2. During the deprecation period
+          <literal>useDune2</literal> will be inversed and used as
+          <literal>useDune1</literal>, eg.
+          <literal>useDune2 = false</literal> will be treated as
+          <literal>useDune1</literal>.
+        </para>
+      </listitem>
       <listitem>
         <para>
           The option <literal>services.thelounge.plugins</literal> has
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 58a1b23d17bf..b420d655b5a1 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -449,6 +449,9 @@ In addition to numerous new and upgraded packages, this release has the followin
   which allows disabling `keytar` and in turn `libsecret` usage
   (which binds to native credential managers / keychain libraries).
 
+- `buildDunePackage` now defaults to using Dune 2 and the option `useDune2` is therefore deprecated and a warning has been added. In its place `useDune1` is added for packages that doesn't work with  Dune 2.
+  During the deprecation period `useDune2` will be inversed and used as `useDune1`, eg. `useDune2 = false` will be treated as `useDune1`.
+
 - The option `services.thelounge.plugins` has been added to allow installing plugins for The Lounge. Plugins can be found in `pkgs.theLoungePlugins.plugins` and `pkgs.theLoungePlugins.themes`.
 
 - The `firmwareLinuxNonfree` package has been renamed to `linux-firmware`.
