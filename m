From: "Dmitry Bogatov" <serenity@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus: rename "enableSystemd" to "systemdSupport"
Date: Sat, 27 May 2023 16:37:14 +0000
Message-ID: <234463.patch.630b105f4791@nixpkgs.nixlore.dev>
In-Reply-To: <234463@nixpkgs.nixlore.dev>
References: <234463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234463/commits/630b105f4791999f6e15e4c4c7cfc05ecb2c1333
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Naming convention <foo>Support seems to be more popular than enable<Foo> in
general, in case of systemd -- 59 to 34 as far as "git grep" concerned, so it
makes sense to unify flags under already dominant convention.

Merging such changes treewide is hard (ref: #177832), so here I follow
suggestion of @doronbehar and make one pull request per package affected.

Naturally, this is no-rebuild change.
---
 pkgs/development/libraries/dbus/default.nix | 6 +++---
 pkgs/top-level/all-packages.nix             | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
index f984f3310300..e3c70da4b676 100644
--- a/pkgs/development/libraries/dbus/default.nix
+++ b/pkgs/development/libraries/dbus/default.nix
@@ -3,7 +3,7 @@
 , fetchurl
 , pkg-config
 , expat
-, enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal
+, withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal
 , systemdMinimal
 , audit
 , libapparmor
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
       libX11
       libICE
       libSM
-    ]) ++ lib.optional enableSystemd systemdMinimal
+    ]) ++ lib.optional withSystemd systemdMinimal
     ++ lib.optionals stdenv.isLinux [ audit libapparmor ];
   # ToDo: optional selinux?
 
@@ -82,7 +82,7 @@ stdenv.mkDerivation rec {
     "--with-systemduserunitdir=${placeholder "out"}/etc/systemd/user"
   ] ++ lib.optional (!x11Support) "--without-x"
   ++ lib.optionals stdenv.isLinux [ "--enable-apparmor" "--enable-libaudit" ]
-  ++ lib.optionals enableSystemd [ "SYSTEMCTL=${systemdMinimal}/bin/systemctl" ];
+  ++ lib.optionals withSystemd [ "SYSTEMCTL=${systemdMinimal}/bin/systemctl" ];
 
   NIX_CFLAGS_LINK = lib.optionalString (!stdenv.isDarwin) "-Wl,--as-needed";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 51898095899d..a7b0e267a466 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20892,7 +20892,7 @@ with pkgs;
     # these things are only used for tests, they don't get into the closure
     shared-mime-info = shared-mime-info.override { glib = glib-untested; };
     desktop-file-utils = desktop-file-utils.override { glib = glib-untested; };
-    dbus = dbus.override { enableSystemd = false; };
+    dbus = dbus.override { withSystemd = false; };
   });
 
   glibmm = callPackage ../development/libraries/glibmm { };
