From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: add isCross convenience attr
Date: Wed, 26 Jan 2022 21:06:10 +0000
Message-ID: <156908.patch.aba94d9b604b@nixpkgs.nixlore.dev>
In-Reply-To: <156908@nixpkgs.nixlore.dev>
References: <156908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156908/commits/aba94d9b604ba8347679fe3091be32d606d7c825
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/from_md/release-notes/rl-2205.section.xml | 7 +++++++
 nixos/doc/manual/release-notes/rl-2205.section.md          | 2 ++
 pkgs/stdenv/generic/default.nix                            | 3 +++
 3 files changed, 12 insertions(+)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index 9f5279732fe4..e6022c4f9337 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -613,6 +613,13 @@
           configuration.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          The <literal>stdenv</literal> now contains a convenience
+          <literal>isCross</literal> which evaluates to
+          <literal>buildPlatform != hostPlatform</literal>.
+        </para>
+      </listitem>
       <listitem>
         <para>
           The option <literal>services.duplicati.dataDir</literal> has
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 629672259b21..9f189d98579a 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -215,6 +215,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - The `services.stubby` module was converted to a [settings-style](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) configuration.
 
+- The `stdenv` now contains a convenience `isCross` which evaluates to `buildPlatform != hostPlatform`.
+
 - The option `services.duplicati.dataDir` has been added to allow changing the location of duplicati's files.
 
 - A new option `boot.initrd.extraModprobeConfig` has been added which can be used to configure kernel modules that are loaded in the initrd.
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 4fb98e5e8013..0e6ba20fd651 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -169,6 +169,9 @@ let
 
       inherit cc hasCC;
 
+      # Convenience to check whether the stdenv is cross-compiling.
+      isCross = buildPlatform != hostPlatform;
+
       # Convenience for doing some very basic shell syntax checking by parsing a script
       # without running any commands. Because this will also skip `shopt -s extglob`
       # commands and extglob affects the Bash parser, we enable extglob always.
