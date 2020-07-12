From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/udev: use udev rules from $lib if present, otherwise $out
Date: Sun, 12 Jul 2020 14:57:39 +0000
Message-ID: <93006.patch.8b9072ff9f0d@nixpkgs.nixlore.dev>
In-Reply-To: <93006@nixpkgs.nixlore.dev>
References: <93006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93006/commits/8b9072ff9f0d911363a05a6cfa0aa8ea4318ea17
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$bin` is meant for executable binaries, not udev rules, and
`./{lib,etc}/udev/rules.d` also doesn't suggest for these to be in
`$bin`.
---
 nixos/doc/manual/release-notes/rl-2009.xml             | 6 ++++++
 nixos/modules/services/hardware/udev.nix               | 2 +-
 pkgs/development/libraries/kde-frameworks/bluez-qt.nix | 2 +-
 3 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
index 688671efffc4..677df8076cb8 100644
--- a/nixos/doc/manual/release-notes/rl-2009.xml
+++ b/nixos/doc/manual/release-notes/rl-2009.xml
@@ -699,6 +699,12 @@ systemd.services.nginx.serviceConfig.ReadWritePaths = [ "/var/www" ];
      There are no functional changes, however this may require updating some configurations to use correct types for all attributes.
     </para>
    </listitem>
+   <listitem>
+    <para>
+     In the case of multiple output derivations, the <link linkend="opt-services.udev.packages">services.udev.packages</link> option
+     now takes udev rules from <literal>lib</literal>, not <literal>bin</literal>.
+    </para>
+   </listitem>
   </itemizedlist>
  </section>
 </section>
diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index 587b9b0234aa..1bb18665ff75 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -190,7 +190,7 @@ in
           <filename><replaceable>pkg</replaceable>/lib/udev/rules.d</filename>
           will be included.
         '';
-        apply = map getBin;
+        apply = map getLib;
       };
 
       path = mkOption {
diff --git a/pkgs/development/libraries/kde-frameworks/bluez-qt.nix b/pkgs/development/libraries/kde-frameworks/bluez-qt.nix
index 9717e770ed51..d00b2afa8511 100644
--- a/pkgs/development/libraries/kde-frameworks/bluez-qt.nix
+++ b/pkgs/development/libraries/kde-frameworks/bluez-qt.nix
@@ -14,6 +14,6 @@ mkDerivation {
   propagatedBuildInputs = [ qtbase ];
   preConfigure = ''
     substituteInPlace CMakeLists.txt \
-      --replace /lib/udev/rules.d "$bin/lib/udev/rules.d"
+      --replace /lib/udev/rules.d "$out/lib/udev/rules.d"
   '';
 }
