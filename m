From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: Add systemd-userdbd.service
Date: Sun, 31 Oct 2021 12:22:03 +0000
Message-ID: <143988.patch.6846754eb219@nixpkgs.nixlore.dev>
In-Reply-To: <143988@nixpkgs.nixlore.dev>
References: <143988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143988/commits/6846754eb2194f93a5744b31f66b036abadd32c3
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This provides the io.systemd.NameServiceSwitch Varlink service and
the io.systemd.Multiplexer varlink service.

This service is completely optional for now. Regardless of it being
enabled userdb records are being used internally by systemd. This just
exposes the API to third parties.

the service and nss_systemd can also read Systemd JSON user records drop
in files for /{run,etc}/userdb , which could be an interesting
alternative to our users perl script in the future. Though I don't want
to add that yet in this PR but maybe in a follow-up PR.

I thought of making the service optional. But the service is only
started through socket activation.
---
 nixos/modules/system/boot/systemd.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 77997ac76863..0de2c036759a 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -159,6 +159,10 @@ let
       "systemd-tmpfiles-setup.service"
       "systemd-tmpfiles-setup-dev.service"
 
+      # userdb public Varlink API
+      "systemd-userdb.socket"
+      "systemd-userdbd.service"
+
       # Misc.
       "systemd-sysctl.service"
       "dbus-org.freedesktop.timedate1.service"
