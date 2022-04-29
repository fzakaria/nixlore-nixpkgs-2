From: =?utf-8?q?=D0=94=D0=B0=D0=BC=D1=98=D0=B0=D0=BD_=D0=93=D0=B5=D0=BE=D1=80?= =?utf-8?q?=D0=B3=D0=B8=D0=B5=D0=B2=D1=81=D0=BA=D0=B8?= <gdamjan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus-broker: use config files in /etc/dbus-1/
Date: Fri, 29 Apr 2022 10:11:50 +0000
Message-ID: <170888.patch.309f002bd563@nixpkgs.nixlore.dev>
In-Reply-To: <170888@nixpkgs.nixlore.dev>
References: <170888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170888/commits/309f002bd563e5ae5df64a997479e492bfb96c45
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dbus-broker by default (and in Nix too) expects a /usr/share/dbus-1/system.conf config file,
and that's hard-coded in the source https://github.com/bus1/dbus-broker/blob/main/src/launch/launcher.c#L1017

but Nixos only has /etc/dbus-1/system.conf (and session.conf).

patch the service units with an explicit `--config-file=` to use the files in /etc/dbus-1/
---
 pkgs/os-specific/linux/dbus-broker/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/os-specific/linux/dbus-broker/default.nix b/pkgs/os-specific/linux/dbus-broker/default.nix
index b7e0a6b61586..9edc43fb2aa3 100644
--- a/pkgs/os-specific/linux/dbus-broker/default.nix
+++ b/pkgs/os-specific/linux/dbus-broker/default.nix
@@ -28,6 +28,13 @@ stdenv.mkDerivation rec {
 
     sed -i $out/lib/systemd/{system,user}/dbus-broker.service \
       -e 's,^ExecReload.*busctl,ExecReload=${systemd}/bin/busctl,'
+
+    # patch service units to use config files in /etc/dbus-1/ instead of /usr/share/dbus-1/
+    sed -i $out/lib/systemd/system/dbus-broker.service \
+      -e 's,^\(ExecStart=.*\)bin/dbus-broker-launch ,\1bin/dbus-broker-launch --config-file=/etc/dbus-1/system.conf ,'
+
+    sed -i $out/lib/systemd/user/dbus-broker.service \
+      -e 's,^\(ExecStart=.*\)bin/dbus-broker-launch ,\1bin/dbus-broker-launch --config-file=/etc/dbus-1/session.conf ,'
   '';
 
   doCheck = true;
