From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: Add systemd-homed*.service to services
Date: Tue, 16 Aug 2022 11:48:56 +0000
Message-ID: <186944.patch.51af2fec6a93@nixpkgs.nixlore.dev>
In-Reply-To: <186944@nixpkgs.nixlore.dev>
References: <186944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186944/commits/51af2fec6a93189b1ce701c15ff49b3de5604f90
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 35280ee07366..649e4454bae4 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -151,6 +151,9 @@ let
     ] ++ optionals cfg.package.withHostnamed [
       "dbus-org.freedesktop.hostname1.service"
       "systemd-hostnamed.service"
+    ] ++ optionals cfg.package.withHomed [
+      "systemd-homed.service"
+      "systemd-homed-activate.service"
     ] ++ [
       "systemd-exit.service"
       "systemd-update-done.service"
