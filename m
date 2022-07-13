From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/pulseaudio: Add implementation-agnostic `available` option
Date: Wed, 13 Jul 2022 11:15:22 +0000
Message-ID: <181350.patch.f63c5d80039f@nixpkgs.nixlore.dev>
In-Reply-To: <181350@nixpkgs.nixlore.dev>
References: <181350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181350/commits/f63c5d80039f24d82ce7e96c0d154e55682dbacf
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/pulseaudio.nix                 | 13 +++++++++++++
 .../modules/services/desktops/pipewire/pipewire.nix |  2 ++
 .../services/x11/desktop-managers/plasma5.nix       |  3 +--
 3 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
index 7c3a284e8780..5456872b3d0a 100644
--- a/nixos/modules/config/pulseaudio.nix
+++ b/nixos/modules/config/pulseaudio.nix
@@ -92,6 +92,19 @@ in {
         '';
       };
 
+      available = mkOption {
+        type = types.bool;
+        default = cfg.enable;
+        defaultText = lib.literalMD "Set to `true` by modules that implement PulseAudio when enabled.";
+        description = ''
+          Whether a server implementing the PulseAudio protocol will be
+          available on the system.
+
+          This should return true regardless of whether that's the official PulseAudio
+          implementation, or e.g. `pipewire`.
+        '';
+      };
+
       systemWide = mkOption {
         type = types.bool;
         default = false;
diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
index 5c6eba889ebe..093d10366454 100644
--- a/nixos/modules/services/desktops/pipewire/pipewire.nix
+++ b/nixos/modules/services/desktops/pipewire/pipewire.nix
@@ -351,6 +351,8 @@ in {
     environment.systemPackages = [ cfg.package ]
                                  ++ optional cfg.jack.enable jack-libs;
 
+    hardware.pulseaudio.available = lib.mkIf cfg.pulse.enable true;
+
     systemd.packages = [ cfg.package ];
 
     # PipeWire depends on DBUS but doesn't list it. Without this booting
diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index 53d3b91bfa17..cc340a0b525e 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -292,8 +292,7 @@ in
         # Optional hardware support features
         ++ lib.optionals config.hardware.bluetooth.enable [ bluedevil bluez-qt pkgs.openobex pkgs.obexftp ]
         ++ lib.optional config.networking.networkmanager.enable plasma-nm
-        ++ lib.optional config.hardware.pulseaudio.enable plasma-pa
-        ++ lib.optional config.services.pipewire.pulse.enable plasma-pa
+        ++ lib.optional config.hardware.pulseaudio.available plasma-pa
         ++ lib.optional config.powerManagement.enable powerdevil
         ++ lib.optional config.services.colord.enable pkgs.colord-kde
         ++ lib.optional config.services.hardware.bolt.enable pkgs.plasma5Packages.plasma-thunderbolt
