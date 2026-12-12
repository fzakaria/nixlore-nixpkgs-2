From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tailscale: Hardening
Date: Sat, 12 Dec 2026 22:16:40 +0000
Message-ID: <601550.patch.9c286b26a5cc@nixpkgs.nixlore.dev>
In-Reply-To: <601550@nixpkgs.nixlore.dev>
References: <601550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601550/commits/9c286b26a5cc2a5e959ca09a88f3d9793d6bcb52
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At some hardening
---
 .../modules/services/networking/tailscale.nix | 71 +++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index 60e53c5f3ae2..69986fbc0997 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -197,6 +197,77 @@ in
       # version mismatches on restart for compatibility with other
       # linux distros.
       stopIfChanged = false;
+
+      # Hardening.
+      # https://tailscale.com/docs/reference/best-practices/device-hardening#suggested-hardening-configuration-based-on-systemd
+      #
+      # Setting to a dedicated user as shown in the example would break `tailscale ssh`,
+      # so keep it as the root user. But it is still useful to harden as systemd installs
+      # filters, and we can drop capabilities.
+      settings = {
+        DeviceAllow = [
+          "/dev/tun rw"
+          "/dev/net/tun rw"
+          "/dev/tpmrm0 rw"
+        ];
+        CapabilityBoundingSet = [
+          "CAP_NET_RAW"
+          "CAP_NET_ADMIN"
+          "CAP_SYS_MODULE"
+          # cap for procps
+          "CAP_SYS_PTRACE"
+          # su cap for taildrive
+          "CAP_SETUID"
+          "CAP_SETGID"
+          # tailscale ssh
+          "CAP_DAC_READ_SEARCH"
+          "CAP_DAC_OVERRIDE"
+          "CAP_FOWNER"
+        ];
+        AmbientCapabilities = [
+          "CAP_NET_RAW"
+          "CAP_NET_ADMIN"
+          "CAP_NET_BIND_SERVICE"
+        ];
+        # For the tun module.
+        # Could also load the module eagerly and disable
+        # this.
+        ProtectKernelModules = false;
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+        ];
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        PrivateMounts = true;
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        MemoryDenyWriteExecute = true;
+        LockPersonality = true;
+        ProtectControlGroups = true;
+        ProtectKernelLogs = true;
+        ProtectSystem = "full";
+        # This doesn't do anything when root, but
+        # in case we ever want to make a non-root option.
+        ProtectProc = "noaccess";
+        SystemCallArchitectures = "native";
+        SystemCallErrorNumber = "EPERM";
+        SystemCallFilter = [
+          "@known"
+          "~@clock"
+          "~@cpu-emulation"
+          "~@raw-io"
+          "~@reboot"
+          "~@mount"
+          "~@obsolete"
+          "~@swap"
+          "~@debug"
+          "~@keyring"
+          "~@pkey"
+        ];
+      };
     };
 
     systemd.services.tailscaled-autoconnect = mkIf (cfg.authKeyFile != null) {
