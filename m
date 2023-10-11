From: "Alejandro Sanchez Medina" <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] 23.11 release notes: update New NixOS configuration modules section
Date: Wed, 11 Oct 2023 15:46:34 +0000
Message-ID: <260467.patch.3900a743e025@nixpkgs.nixlore.dev>
In-Reply-To: <260467@nixpkgs.nixlore.dev>
References: <260467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260467/commits/3900a743e025e16caf64d08a9685043bbacfd33a
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2311.section.md   | 34 ++++++++++++-------
 1 file changed, 22 insertions(+), 12 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index d97e30396850..476715cbd7bc 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -29,16 +29,23 @@
 - All [ROCm](https://rocm.docs.amd.com/en/latest/) packages have been updated to 5.7.0.
   - [ROCm](https://rocm.docs.amd.com/en/latest/) package attribute sets are versioned: `rocmPackages` -> `rocmPackages_5`.
 
-## New Modules {#sec-release-23.11-new-modules}
+## New NixOS Configuration Modules {#sec-release-23.11-new-modules}
 
-<!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
+### Hardware {#sec-release-23.11-new-hardware-options}
 
 [hardware.infiniband.enable](#opt-hardware.infiniband.enable)
 : `hardware/infiniband.nix` adds infiniband subnet manager support using an [opensm](https://github.com/linux-rdma/opensm) systemd-template service, instantiated on card guids. The module also adds kernel modules and cli tooling to help administrators debug and measure performance.
 
+[hardware.tuxedo-rs.enable](#opt-hardware.tuxedo-rs.enable)
+: [tuxedo-rs](https://github.com/AaronErhardt/tuxedo-rs), Rust utilities for interacting with hardware from TUXEDO Computers.
+
+### Networking {#sec-release-23.11-new-networking-options}
+
 [networking.jool.enable](#opt-networking.jool.enable)
 : [Jool](https://nicmx.github.io/Jool/en/index.html), a kernelspace NAT64 and SIIT implementation, providing translation between IPv4 and IPv6.
 
+### Programs {#sec-release-23.11-new-program-options}
+
 [programs.ns-usbloader](#opt-programs.ns-usbloader.enable)
 : [NS-USBLoader](https://github.com/developersu/ns-usbloader/), an all-in-one tool for managing Nintendo Switch homebrew.
 
@@ -48,6 +55,8 @@
 [programs.wayfire](#opt-programs.wayfire.enable)
 : [wayfire](https://wayfire.org), A modular and extensible wayland compositor.
 
+### Services {#sec-release-23.11-new-service-options}
+
 [services.acme-dns](#opt-services.acme-dns.enable)
 : [acme-dns](https://github.com/joohoi/acme-dns), a limited DNS server to handle ACME DNS challenges easily and securely.
 
@@ -81,15 +90,24 @@
 [services.honk](#opt-services.honk.enable)
 : [Honk](https://humungus.tedunangst.com/r/honk), a complete ActivityPub server with minimal setup and support costs.
 
+[services.mautrix-whatsapp.enable](#opt-services.mautrix-whatsapp.enable)
+: [mautrix-whatsapp](https://docs.mau.fi/bridges/go/whatsapp/index.html), a Matrix-WhatsApp puppeting bridge
+
 [services.mchprs](#opt-services.mchprs.enable)
 : [MCHPRS](https://github.com/MCHPR/MCHPRS), a multithreaded Minecraft server built for redstone.
 
+[services.mobilizon.enable](#opt-services.mautrix-whatsapp.enable)
+: [Mobilizon](https://joinmobilizon.org/), a Fediverse platform for publishing events.
+
 [services.netclient](#opt-services.netclient.enable)
 : [netclient](https://github.com/gravitl/netclient), an automated WireGuard® Management Client.
 
 [services.nncp](#opt-services.nncp.caller.enable)
 : [NNCP](http://www.nncpgo.org/). Added nncp-daemon and nncp-caller services. Configuration is set with [programs.nncp.settings](#opt-programs.nncp.settings).
 
+[services.osquery.enable](#opt-services.osquery.enable)
+: [osquery](https://www.osquery.io/), a SQL powered operating system instrumentation, monitoring, and analytics.
+
 [services.pgbouncer](#opt-services.pgbouncer.enable)
 : [pgBouncer](https://www.pgbouncer.org), a PostgreSQL connection pooler.
 
@@ -111,19 +129,11 @@
 [services.zitadel](#opt-services.zitadel.enable)
 : [ZITADEL](https://zitadel.com), a turnkey identity and access management platform.
 
+### Systemd {#sec-release-23.11-new-systemd-options}
+
 [systemd.sysupdate](opt-systemd.sysupdate)
 : [systemd-sysupdate](https://www.freedesktop.org/software/systemd/man/systemd-sysupdate.html), atomically updates the host OS, container images, portable service images or other sources.
 
-<!-- Find their modules and add them to the previous list -->
-miscellaneous
-: - [matrix-whatsapp](https://docs.mau.fi/bridges/go/whatsapp/index.html), a Matrix-WhatsApp puppeting bridge
-
-  - [Mobilizon](https://joinmobilizon.org/), a Fediverse platform for publishing events.
-
-  - [osquery](https://www.osquery.io/), a SQL powered operating system instrumentation, monitoring, and analytics.
-
-  - [tuxedo-rs](https://github.com/AaronErhardt/tuxedo-rs), Rust utilities for interacting with hardware from TUXEDO Computers.
-
 ## Backward Incompatibilities {#sec-release-23.11-incompatibilities}
 
 - `network-online.target` has been fixed to no longer time out for systems with `networking.useDHCP = true` and `networking.useNetworkd = true`.
