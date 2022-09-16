From: "Rosario Pulella" <RosarioPulella@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mako: Connect dbus service to systemd service
Date: Fri, 16 Sep 2022 04:51:14 +0000
Message-ID: <191448.patch.2acfd911cca9@nixpkgs.nixlore.dev>
In-Reply-To: <191448@nixpkgs.nixlore.dev>
References: <191448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191448/commits/2acfd911cca90781625d4715e9daa7c4caf97e75
X-GitHub-Login: Rosuavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch provided dbus service file to point to systemd service file.
---
 pkgs/applications/misc/mako/default.nix                   | 5 +++++
 pkgs/applications/misc/mako/systemd-dbus-activation.patch | 7 +++++++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/applications/misc/mako/systemd-dbus-activation.patch

diff --git a/pkgs/applications/misc/mako/default.nix b/pkgs/applications/misc/mako/default.nix
index 42f3a271b969..23f649b4cbb4 100644
--- a/pkgs/applications/misc/mako/default.nix
+++ b/pkgs/applications/misc/mako/default.nix
@@ -14,6 +14,11 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-/+XYf8FiH4lk7f7/pMt43hm13mRK+UqvaNOpf1TI6m4=";
   };
 
+  patches = [
+    # source: https://github.com/archlinux/svntogit-community/blob/2fae8c15a0459ac6562daee5b0d39ac6f038ba13/repos/community-x86_64/systemd-dbus-activation.patch
+    ./systemd-dbus-activation.patch
+  ];
+
   nativeBuildInputs = [ meson ninja pkg-config scdoc wayland-protocols wrapGAppsHook ];
   buildInputs = [ systemd pango cairo gdk-pixbuf wayland ];
 
diff --git a/pkgs/applications/misc/mako/systemd-dbus-activation.patch b/pkgs/applications/misc/mako/systemd-dbus-activation.patch
new file mode 100644
index 000000000000..aa007cc10d37
--- /dev/null
+++ b/pkgs/applications/misc/mako/systemd-dbus-activation.patch
@@ -0,0 +1,7 @@
+--- a/fr.emersion.mako.service.in
++++ b/fr.emersion.mako.service.in
+@@ -1,3 +1,4 @@
+ [D-BUS Service]
+ Name=org.freedesktop.Notifications
+ Exec=@bindir@/mako
++SystemdService=mako.service
