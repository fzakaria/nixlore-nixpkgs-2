From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/79] nixos/containers-next: fix `systemd-networkd-wait-online.service` hanging indefinetely
Date: Tue, 05 Oct 2021 19:47:06 +0000
Message-ID: <140669.patch.f93309de4d43@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/f93309de4d435cc0a804370ae1231b44bce17bdc
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/140669#discussion_r768911989
for further context.

Co-authored-by: Franz Pletz <fpletz@fnordicwalking.de>
Co-authored-by: zseri <zseri.devel@ytrizja.de>
---
 .../containers-next/container-profile.nix           | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/nixos/modules/virtualisation/containers-next/container-profile.nix b/nixos/modules/virtualisation/containers-next/container-profile.nix
index c55309fac579..1e29ae1250ae 100644
--- a/nixos/modules/virtualisation/containers-next/container-profile.nix
+++ b/nixos/modules/virtualisation/containers-next/container-profile.nix
@@ -7,18 +7,6 @@
     # `/nix/store`) and this doesn't like sudo.
     security.sudo.package = mkDefault pkgs.sudo-nspawn;
 
-    # FIXME get rid of this hack!
-    # On a test-system I experienced that this service was hanging for no reason.
-    # After a config-activation in ExecReload which affected larger parts of the OS in the
-    # container, `nixops` waited until the timeout was reached. However, the networkd
-    # was routable and the `host0` interface reached the state `configured`. Hence I'd guess
-    # that this is a networkd bug that requires investigation. Until then, I'll leave
-    # this as-is.
-    systemd.services.systemd-networkd-wait-online.serviceConfig.ExecStart = mkForce [
-      ""
-      "/run/current-system/sw/bin/true"
-    ];
-
     # Containers are supposed to use systemd-networkd to have a proper
     # networking stack even during boot-up.
     networking = {
@@ -31,7 +19,6 @@
         Virtualization = "container";
         Name = "host0";
       };
-      linkConfig.RequiredForOnline = "no";
       dhcpConfig.UseTimezone = "yes";
       networkConfig = {
         DHCP = "yes";
