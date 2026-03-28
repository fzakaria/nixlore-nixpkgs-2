From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] treewide: remove `default = { };`
Date: Sat, 28 Mar 2026 22:07:36 +0000
Message-ID: <504511.patch.c79ccda473c8@nixpkgs.nixlore.dev>
In-Reply-To: <504511@nixpkgs.nixlore.dev>
References: <504511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504511/commits/c79ccda473c89051c06fcaf9bde6325a09862dd3
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: cinereal <cinereal@riseup.net>
---
 .../modules/declare-attrsOfSub-any-enable.nix |  1 -
 lib/tests/modules/declare-lazyAttrsOf.nix     |  1 -
 lib/tests/modules/declare-set.nix             |  1 -
 lib/tests/modules/deferred-module.nix         |  2 --
 .../modules/error-typo-deeply-nested.nix      |  1 -
 lib/tests/modules/error-typo-submodule.nix    |  1 -
 lib/tests/modules/v2-check-coherence.nix      |  4 ---
 nixos/lib/systemd-unit-options.nix            |  7 ----
 nixos/lib/testing/nodes.nix                   |  2 --
 nixos/modules/config/system-environment.nix   |  1 -
 nixos/modules/config/users-groups.nix         |  3 --
 nixos/modules/config/xdg/mime.nix             |  2 --
 nixos/modules/config/xdg/terminal-exec.nix    |  1 -
 nixos/modules/hardware/iosched.nix            |  1 -
 nixos/modules/hardware/printers.nix           |  1 -
 nixos/modules/hardware/xpadneo.nix            |  2 --
 nixos/modules/i18n/input-method/fcitx5.nix    |  2 --
 nixos/modules/image/repart.nix                |  3 --
 nixos/modules/programs/bash/bash.nix          |  1 -
 nixos/modules/programs/bat.nix                |  1 -
 nixos/modules/programs/chromium.nix           |  1 -
 nixos/modules/programs/dconf.nix              |  1 -
 nixos/modules/programs/firefox.nix            |  1 -
 nixos/modules/programs/foot/default.nix       |  1 -
 nixos/modules/programs/gnupg.nix              |  1 -
 nixos/modules/programs/htop.nix               |  1 -
 nixos/modules/programs/less.nix               |  1 -
 nixos/modules/programs/msmtp.nix              |  1 -
 nixos/modules/programs/neovim.nix             |  1 -
 .../modules/programs/nix-required-mounts.nix  |  1 -
 nixos/modules/programs/rush.nix               |  1 -
 nixos/modules/programs/schroot.nix            |  1 -
 nixos/modules/programs/ssh.nix                |  1 -
 nixos/modules/programs/thunderbird.nix        |  1 -
 nixos/modules/programs/tsm-client.nix         |  1 -
 nixos/modules/programs/wayland/dms-shell.nix  |  1 -
 nixos/modules/programs/wayland/uwsm.nix       |  1 -
 nixos/modules/programs/xfs_quota.nix          |  1 -
 nixos/modules/programs/yazi.nix               |  2 --
 .../programs/zsh/zsh-autosuggestions.nix      |  1 -
 .../programs/zsh/zsh-syntax-highlighting.nix  |  1 -
 nixos/modules/security/acme/default.nix       |  1 -
 nixos/modules/security/apparmor.nix           |  1 -
 nixos/modules/security/dhparams.nix           |  1 -
 nixos/modules/security/pam.nix                |  1 -
 .../services/admin/komodo-periphery.nix       |  1 -
 nixos/modules/services/admin/salt/minion.nix  |  1 -
 .../services/amqp/activemq/default.nix        |  1 -
 nixos/modules/services/audio/alsa.nix         |  3 --
 nixos/modules/services/audio/liquidsoap.nix   |  2 --
 nixos/modules/services/audio/mpdscribble.nix  |  1 -
 nixos/modules/services/audio/tts.nix          |  1 -
 nixos/modules/services/backup/bacula.nix      |  1 -
 nixos/modules/services/backup/borgbackup.nix  |  1 -
 nixos/modules/services/backup/pgbackrest.nix  |  2 --
 .../backup/postgresql-wal-receiver.nix        |  2 --
 nixos/modules/services/backup/rsnapshot.nix   |  1 -
 nixos/modules/services/backup/sanoid.nix      |  1 -
 nixos/modules/services/backup/snapraid.nix    |  1 -
 nixos/modules/services/backup/syncoid.nix     |  2 --
 nixos/modules/services/backup/znapzend.nix    |  1 -
 .../services/blockchain/ethereum/geth.nix     |  1 -
 .../services/cluster/druid/default.nix        |  2 --
 .../services/cluster/hadoop/default.nix       |  8 -----
 .../modules/services/cluster/hadoop/hbase.nix |  2 --
 .../modules/services/cluster/hadoop/hdfs.nix  |  1 -
 .../modules/services/cluster/hadoop/yarn.nix  |  1 -
 .../cluster/kubernetes/addon-manager.nix      |  1 -
 .../services/cluster/patroni/default.nix      |  1 -
 .../services/cluster/rancher/default.nix      |  1 -
 .../services/computing/slurm/slurm.nix        |  1 -
 .../buildkite-agents.nix                      |  1 -
 .../github-runner/options.nix                 |  2 --
 .../gitlab-runner/runner.nix                  |  2 --
 .../gocd-agent/default.nix                    |  1 -
 .../gocd-server/default.nix                   |  1 -
 .../continuous-integration/hydra/default.nix  |  1 -
 .../jenkins/default.nix                       |  1 -
 .../radicle/ci-broker.nix                     |  2 --
 .../woodpecker/server.nix                     |  1 -
 .../modules/services/databases/cassandra.nix  |  1 -
 nixos/modules/services/databases/couchdb.nix  |  1 -
 .../modules/services/databases/influxdb2.nix  |  2 --
 nixos/modules/services/databases/mysql.nix    |  1 -
 nixos/modules/services/databases/neo4j.nix    |  1 -
 nixos/modules/services/databases/openldap.nix |  1 -
 .../modules/services/databases/pgbouncer.nix  |  2 --
 nixos/modules/services/databases/pgmanage.nix |  1 -
 nixos/modules/services/desktops/geoclue2.nix  |  1 -
 .../services/desktops/pipewire/pipewire.nix   |  2 --
 .../desktops/pipewire/wireplumber.nix         |  1 -
 .../services/desktops/system76-scheduler.nix  |  1 -
 nixos/modules/services/development/athens.nix |  1 -
 .../services/development/jupyter/default.nix  |  1 -
 .../development/jupyter/kernel-options.nix    |  1 -
 .../development/turborepo-remote-cache.nix    |  1 -
 .../modules/services/display-managers/gdm.nix |  1 -
 .../services/display-managers/generic.nix     |  1 -
 .../modules/services/display-managers/ly.nix  |  1 -
 .../display-managers/plasma-login-manager.nix |  1 -
 .../services/display-managers/sddm.nix        |  1 -
 nixos/modules/services/finance/odoo.nix       |  1 -
 .../modules/services/games/archisteamfarm.nix |  2 --
 nixos/modules/services/games/armagetronad.nix |  1 -
 .../services/games/crossfire-server.nix       |  1 -
 nixos/modules/services/games/factorio.nix     |  1 -
 .../services/games/minecraft-server.nix       |  2 --
 .../services/games/minetest-server.nix        |  1 -
 nixos/modules/services/hardware/asusd.nix     |  1 -
 nixos/modules/services/hardware/bluetooth.nix |  1 -
 nixos/modules/services/hardware/kmonad.nix    |  1 -
 nixos/modules/services/hardware/rauc.nix      |  1 -
 .../hardware/sane_extra_backends/brscan4.nix  |  1 -
 nixos/modules/services/hardware/thinkfan.nix  |  1 -
 nixos/modules/services/hardware/tlp.nix       |  1 -
 nixos/modules/services/hardware/tuned.nix     |  1 -
 .../wyoming/faster-whisper.nix                |  1 -
 nixos/modules/services/logging/awstats.nix    |  1 -
 nixos/modules/services/logging/filebeat.nix   |  2 --
 nixos/modules/services/logging/logcheck.nix   |  1 -
 nixos/modules/services/logging/ulogd.nix      |  1 -
 nixos/modules/services/mail/mailman.nix       |  1 -
 nixos/modules/services/mail/mailpit.nix       |  1 -
 nixos/modules/services/mail/postfix.nix       |  1 -
 nixos/modules/services/mail/public-inbox.nix  |  1 -
 nixos/modules/services/mail/rspamd.nix        |  1 -
 nixos/modules/services/mail/rss2email.nix     |  1 -
 nixos/modules/services/mail/stalwart.nix      |  1 -
 nixos/modules/services/mail/sympa.nix         |  2 --
 nixos/modules/services/mail/zeyple.nix        |  1 -
 nixos/modules/services/matrix/maubot.nix      |  2 --
 nixos/modules/services/matrix/pantalaimon.nix |  1 -
 nixos/modules/services/matrix/synapse.nix     |  1 -
 nixos/modules/services/matrix/tuwunel.nix     |  1 -
 nixos/modules/services/misc/ananicy.nix       |  1 -
 nixos/modules/services/misc/angrr.nix         |  1 -
 nixos/modules/services/misc/bees.nix          |  1 -
 nixos/modules/services/misc/cgminer.nix       |  1 -
 .../modules/services/misc/docker-registry.nix |  1 -
 nixos/modules/services/misc/dysnomia.nix      |  1 -
 nixos/modules/services/misc/gitlab.nix        |  2 --
 nixos/modules/services/misc/klipper.nix       |  1 -
 nixos/modules/services/misc/moonraker.nix     |  1 -
 nixos/modules/services/misc/mqtt2influxdb.nix |  1 -
 nixos/modules/services/misc/n8n.nix           |  2 --
 nixos/modules/services/misc/packagekit.nix    |  1 -
 nixos/modules/services/misc/pinchflat.nix     |  1 -
 nixos/modules/services/misc/radicle.nix       |  1 -
 nixos/modules/services/misc/redmine.nix       |  1 -
 nixos/modules/services/misc/renovate.nix      |  2 --
 nixos/modules/services/misc/rsync.nix         |  2 --
 nixos/modules/services/misc/snapper.nix       |  1 -
 .../modules/services/misc/tandoor-recipes.nix |  1 -
 .../services/misc/taskserver/default.nix      |  1 -
 nixos/modules/services/misc/uhub.nix          |  1 -
 .../modules/services/misc/workout-tracker.nix |  1 -
 nixos/modules/services/monitoring/cockpit.nix |  2 --
 .../services/monitoring/datadog-agent.nix     |  1 -
 .../modules/services/monitoring/gitwatch.nix  |  1 -
 .../services/monitoring/glpi-agent.nix        |  1 -
 nixos/modules/services/monitoring/goss.nix    |  1 -
 nixos/modules/services/monitoring/karma.nix   |  1 -
 .../services/monitoring/metricbeat.nix        |  1 -
 nixos/modules/services/monitoring/netdata.nix |  2 --
 nixos/modules/services/monitoring/osquery.nix |  1 -
 .../monitoring/prometheus/default.nix         |  1 -
 .../prometheus/exporters/bitcoin.nix          |  1 -
 .../prometheus/exporters/restic.nix           |  1 -
 .../monitoring/prometheus/exporters/sql.nix   |  1 -
 .../services/monitoring/scollector.nix        |  1 -
 nixos/modules/services/monitoring/thanos.nix  |  1 -
 nixos/modules/services/monitoring/ups.nix     |  1 -
 .../services/monitoring/zabbix-proxy.nix      |  1 -
 .../services/monitoring/zabbix-server.nix     |  1 -
 .../services/network-filesystems/ceph.nix     |  2 --
 .../network-filesystems/openafs/client.nix    |  1 -
 .../network-filesystems/openafs/server.nix    |  1 -
 .../network-filesystems/orangefs/server.nix   |  1 -
 .../services/network-filesystems/tahoe.nix    |  2 --
 nixos/modules/services/networking/atalkd.nix  |  1 -
 .../services/networking/avahi-daemon.nix      |  1 -
 .../services/networking/ax25/axports.nix      |  1 -
 nixos/modules/services/networking/babeld.nix  |  1 -
 .../services/networking/centrifugo.nix        |  1 -
 nixos/modules/services/networking/cgit.nix    |  1 -
 nixos/modules/services/networking/cjdns.nix   |  1 -
 .../modules/services/networking/create_ap.nix |  1 -
 .../networking/fastnetmon-advanced.nix        |  1 -
 .../modules/services/networking/fedimintd.nix |  1 -
 .../modules/services/networking/firewall.nix  |  1 -
 .../services/networking/firewalld/service.nix |  1 -
 .../services/networking/firezone/server.nix   |  3 --
 nixos/modules/services/networking/frp.nix     |  1 -
 .../services/networking/ghostunnel.nix        |  1 -
 .../modules/services/networking/headscale.nix |  1 -
 nixos/modules/services/networking/hostapd.nix |  2 --
 nixos/modules/services/networking/i2pd.nix    |  1 -
 nixos/modules/services/networking/inadyn.nix  |  1 -
 .../services/networking/iscsi/target.nix      |  1 -
 nixos/modules/services/networking/iwd.nix     |  1 -
 .../services/networking/jibri/default.nix     |  1 -
 nixos/modules/services/networking/jigasi.nix  |  1 -
 nixos/modules/services/networking/jool.nix    |  1 -
 .../networking/keepalived/default.nix         |  1 -
 .../modules/services/networking/libreswan.nix |  1 -
 .../modules/services/networking/mosquitto.nix |  2 --
 nixos/modules/services/networking/nebula.nix  |  1 -
 .../networking/networkd-dispatcher.nix        |  1 -
 .../services/networking/networkmanager.nix    |  2 --
 .../services/networking/nntp-proxy.nix        |  1 -
 nixos/modules/services/networking/nsd.nix     |  1 -
 nixos/modules/services/networking/nylon.nix   |  1 -
 .../services/networking/openconnect.nix       |  1 -
 .../services/networking/pdns-recursor.nix     |  1 -
 nixos/modules/services/networking/pppd.nix    |  1 -
 .../modules/services/networking/radicale.nix  |  1 -
 nixos/modules/services/networking/searx.nix   |  1 -
 .../strongswan-swanctl/param-constructors.nix |  1 -
 nixos/modules/services/networking/stunnel.nix |  1 -
 .../modules/services/networking/sunshine.nix  |  1 -
 .../services/networking/supplicant.nix        |  2 --
 .../modules/services/networking/syncthing.nix |  1 -
 .../services/networking/tailscale-serve.nix   |  1 -
 .../modules/services/networking/thelounge.nix |  1 -
 nixos/modules/services/networking/tinc.nix    |  1 -
 .../services/networking/udp-over-tcp.nix      |  1 -
 .../services/networking/vdirsyncer.nix        |  2 --
 nixos/modules/services/networking/webhook.nix |  1 -
 .../modules/services/networking/wg-quick.nix  |  1 -
 .../modules/services/networking/wstunnel.nix  |  1 -
 .../services/networking/x2goserver.nix        |  1 -
 nixos/modules/services/networking/zeronet.nix |  1 -
 .../services/networking/znc/default.nix       |  1 -
 nixos/modules/services/search/nominatim.nix   |  1 -
 nixos/modules/services/security/aesmd.nix     |  1 -
 nixos/modules/services/security/authelia.nix  |  1 -
 nixos/modules/services/security/clamav.nix    |  1 -
 nixos/modules/services/security/kanidm.nix    |  4 ---
 .../services/security/oauth2-proxy-nginx.nix  |  1 -
 nixos/modules/services/security/reaction.nix  |  1 -
 .../modules/services/security/vault-agent.nix |  1 -
 nixos/modules/services/torrent/deluge.nix     |  1 -
 nixos/modules/services/torrent/magnetico.nix  |  1 -
 .../modules/services/video/go2rtc/default.nix |  1 -
 nixos/modules/services/video/v4l2-relayd.nix  |  1 -
 nixos/modules/services/web-apps/agorakit.nix  |  1 -
 nixos/modules/services/web-apps/bookstack.nix |  1 -
 .../modules/services/web-apps/code-server.nix |  1 -
 nixos/modules/services/web-apps/davis.nix     |  1 -
 nixos/modules/services/web-apps/dokuwiki.nix  |  1 -
 nixos/modules/services/web-apps/dolibarr.nix  |  1 -
 nixos/modules/services/web-apps/fider.nix     |  1 -
 .../web-apps/firefly-iii-data-importer.nix    |  1 -
 .../modules/services/web-apps/firefly-iii.nix |  1 -
 nixos/modules/services/web-apps/gancio.nix    |  1 -
 nixos/modules/services/web-apps/gerrit.nix    |  1 -
 .../web-apps/icingaweb2/icingaweb2.nix        |  2 --
 .../modules/services/web-apps/jitsi-meet.nix  |  2 --
 nixos/modules/services/web-apps/kanboard.nix  |  4 ---
 nixos/modules/services/web-apps/keycloak.nix  |  1 -
 .../services/web-apps/lasuite-meet.nix        |  1 -
 nixos/modules/services/web-apps/lauti.nix     |  1 -
 nixos/modules/services/web-apps/librechat.nix |  1 -
 .../services/web-apps/libretranslate.nix      |  1 -
 .../modules/services/web-apps/linkwarden.nix  |  2 --
 .../modules/services/web-apps/lubelogger.nix  |  1 -
 nixos/modules/services/web-apps/mastodon.nix  |  1 -
 nixos/modules/services/web-apps/mealie.nix    |  1 -
 nixos/modules/services/web-apps/mediawiki.nix |  1 -
 nixos/modules/services/web-apps/monica.nix    |  1 -
 nixos/modules/services/web-apps/movim.nix     |  2 --
 .../web-apps/nextcloud-whiteboard-server.nix  |  1 -
 nixos/modules/services/web-apps/nextcloud.nix |  3 --
 nixos/modules/services/web-apps/node-red.nix  |  1 -
 nixos/modules/services/web-apps/ocis.nix      |  1 -
 .../services/web-apps/openvscode-server.nix   |  1 -
 nixos/modules/services/web-apps/part-db.nix   |  1 -
 nixos/modules/services/web-apps/pdfding.nix   |  1 -
 .../modules/services/web-apps/photoprism.nix  |  1 -
 nixos/modules/services/web-apps/pixelfed.nix  |  1 -
 .../modules/services/web-apps/privatebin.nix  |  1 -
 nixos/modules/services/web-apps/wordpress.nix |  1 -
 .../services/web-servers/caddy/default.nix    |  1 -
 .../modules/services/web-servers/fcgiwrap.nix |  1 -
 .../web-servers/h2o/vhost-options.nix         |  1 -
 .../modules/services/web-servers/merecat.nix  |  1 -
 .../services/web-servers/nginx/default.nix    |  1 -
 .../web-servers/nginx/location-options.nix    |  1 -
 .../web-servers/nginx/vhost-options.nix       |  2 --
 .../services/web-servers/phpfpm/default.nix   |  1 -
 nixos/modules/system/boot/clevis.nix          |  1 -
 nixos/modules/system/boot/kernel.nix          |  3 --
 .../modules/system/boot/loader/grub/grub.nix  |  2 --
 .../system/boot/loader/limine/limine.nix      |  1 -
 .../system/boot/loader/refind/refind.nix      |  1 -
 .../boot/loader/systemd-boot/systemd-boot.nix |  2 --
 nixos/modules/system/boot/modprobe.nix        |  1 -
 nixos/modules/system/boot/networkd.nix        | 35 -------------------
 nixos/modules/system/boot/resolved.nix        |  1 -
 nixos/modules/system/boot/stage-1.nix         |  2 --
 nixos/modules/system/boot/systemd.nix         |  4 ---
 nixos/modules/system/boot/systemd/initrd.nix  |  8 -----
 nixos/modules/system/boot/systemd/nspawn.nix  |  2 --
 nixos/modules/system/boot/systemd/user.nix    |  3 --
 nixos/modules/system/etc/etc.nix              |  1 -
 .../system/service/systemd/service.nix        |  2 --
 nixos/modules/tasks/filesystems.nix           |  2 --
 nixos/modules/tasks/filesystems/nfs.nix       |  1 -
 nixos/modules/tasks/filesystems/zfs.nix       |  1 -
 nixos/modules/tasks/network-interfaces.nix    |  7 ----
 .../modules/virtualisation/amazon-options.nix |  3 --
 nixos/modules/virtualisation/containerd.nix   |  1 -
 .../guest-networking-options.nix              |  1 -
 nixos/modules/virtualisation/libvirtd.nix     |  1 -
 .../virtualisation/nixos-containers.nix       |  2 --
 .../modules/virtualisation/oci-containers.nix |  2 --
 .../virtualisation/openstack-options.nix      |  3 --
 .../modules/virtualisation/proxmox-image.nix  |  1 -
 nixos/modules/virtualisation/qemu-vm.nix      |  1 -
 pkgs/pkgs-lib/formats.nix                     |  2 --
 pkgs/top-level/config.nix                     |  1 -
 321 files changed, 461 deletions(-)

diff --git a/lib/tests/modules/declare-attrsOfSub-any-enable.nix b/lib/tests/modules/declare-attrsOfSub-any-enable.nix
index fc952dd23836..c40c51fadcb3 100644
--- a/lib/tests/modules/declare-attrsOfSub-any-enable.nix
+++ b/lib/tests/modules/declare-attrsOfSub-any-enable.nix
@@ -20,7 +20,6 @@ in
 {
   options = {
     attrsOfSub = lib.mkOption {
-      default = { };
       example = { };
       type = lib.types.attrsOf (lib.types.submodule [ submod ]);
       description = ''
diff --git a/lib/tests/modules/declare-lazyAttrsOf.nix b/lib/tests/modules/declare-lazyAttrsOf.nix
index f98b705760f7..0392d1db1beb 100644
--- a/lib/tests/modules/declare-lazyAttrsOf.nix
+++ b/lib/tests/modules/declare-lazyAttrsOf.nix
@@ -2,6 +2,5 @@
 {
   options.value = lib.mkOption {
     type = lib.types.lazyAttrsOf (lib.types.str // { emptyValue.value = "empty"; });
-    default = { };
   };
 }
diff --git a/lib/tests/modules/declare-set.nix b/lib/tests/modules/declare-set.nix
index 884e6f34ac12..fddc748b555b 100644
--- a/lib/tests/modules/declare-set.nix
+++ b/lib/tests/modules/declare-set.nix
@@ -2,7 +2,6 @@
 
 {
   options.set = lib.mkOption {
-    default = { };
     example = {
       a = 1;
     };
diff --git a/lib/tests/modules/deferred-module.nix b/lib/tests/modules/deferred-module.nix
index 0b280b824674..07e2d38085fa 100644
--- a/lib/tests/modules/deferred-module.nix
+++ b/lib/tests/modules/deferred-module.nix
@@ -24,7 +24,6 @@ in
           type = lazyAttrsOf (submodule {
             imports = [ config.default ];
           });
-          default = { };
         };
         options.default = mkOption {
           type = deferredModule;
@@ -43,7 +42,6 @@ in
         {
           options.settingsDict = lib.mkOption {
             type = lazyAttrsOf str;
-            default = { };
           };
           options.bottom = lib.mkOption { type = enum [ ]; };
         };
diff --git a/lib/tests/modules/error-typo-deeply-nested.nix b/lib/tests/modules/error-typo-deeply-nested.nix
index 978bd088494d..18d0d89e3c16 100644
--- a/lib/tests/modules/error-typo-deeply-nested.nix
+++ b/lib/tests/modules/error-typo-deeply-nested.nix
@@ -28,7 +28,6 @@
             };
           }
         );
-        default = { };
       };
     };
   };
diff --git a/lib/tests/modules/error-typo-submodule.nix b/lib/tests/modules/error-typo-submodule.nix
index 5a9db862e584..3e044f6fe411 100644
--- a/lib/tests/modules/error-typo-submodule.nix
+++ b/lib/tests/modules/error-typo-submodule.nix
@@ -16,7 +16,6 @@
         };
       }
     );
-    default = { };
   };
 
   config = {
diff --git a/lib/tests/modules/v2-check-coherence.nix b/lib/tests/modules/v2-check-coherence.nix
index 60e134ff483e..8096632dff06 100644
--- a/lib/tests/modules/v2-check-coherence.nix
+++ b/lib/tests/modules/v2-check-coherence.nix
@@ -42,7 +42,6 @@ in
   # Test 1: Ad-hoc check override in nested type should be detected
   options.adhocFail = mkOption {
     type = types.lazyAttrsOf adhocOverrideType;
-    default = { };
   };
   config.adhocFail = {
     foo = { };
@@ -90,21 +89,18 @@ in
   # Test 2: Using addCheck should work correctly
   options.addCheckPass = mkOption {
     type = types.lazyAttrsOf properlyCheckedType;
-    default = { };
   };
   config.addCheckPass.bar.foo = "value";
 
   # Test 3: addCheck should validate values properly
   options.addCheckFail = mkOption {
     type = types.lazyAttrsOf failingCheckedType;
-    default = { };
   };
   config.addCheckFail.bar.baz = "value"; # Missing required 'foo' attribute
 
   # Test 4: Normal v2 types should work without coherence errors
   options.normalPass = mkOption {
     type = types.lazyAttrsOf (types.attrsOf types.int);
-    default = { };
   };
   config.normalPass.foo.bar = 42;
 
diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
index e84d18f600d5..59476ccae929 100644
--- a/nixos/lib/systemd-unit-options.nix
+++ b/nixos/lib/systemd-unit-options.nix
@@ -248,7 +248,6 @@ rec {
       };
 
       unitConfig = mkOption {
-        default = { };
         example = {
           RequiresMountsFor = "/data";
         };
@@ -375,7 +374,6 @@ rec {
         };
 
         serviceConfig = mkOption {
-          default = { };
           example = {
             RestartSec = 5;
           };
@@ -639,7 +637,6 @@ rec {
       };
 
       socketConfig = mkOption {
-        default = { };
         example = {
           ListenStream = "/run/my-socket";
         };
@@ -672,7 +669,6 @@ rec {
     options = {
 
       timerConfig = mkOption {
-        default = { };
         example = {
           OnCalendar = "Sun 14:00:00";
           Unit = "foo.service";
@@ -707,7 +703,6 @@ rec {
     options = {
 
       pathConfig = mkOption {
-        default = { };
         example = {
           PathChanged = "/some/path";
           Unit = "changedpath.service";
@@ -770,7 +765,6 @@ rec {
       };
 
       mountConfig = mkOption {
-        default = { };
         example = {
           DirectoryMode = "0775";
         };
@@ -845,7 +839,6 @@ rec {
     options = {
 
       sliceConfig = mkOption {
-        default = { };
         example = {
           MemoryMax = "2G";
         };
diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index 7384dec68895..806f37e57826 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -184,7 +184,6 @@ in
 
     containers = mkOption {
       type = types.lazyAttrsOf config.container.type;
-      default = { };
       visible = "shallow";
       description = ''
         An attribute set of NixOS configuration modules representing systemd-nspawn containers that can be started during a test.
@@ -282,7 +281,6 @@ in
 
     node.specialArgs = mkOption {
       type = types.lazyAttrsOf types.raw;
-      default = { };
       description = ''
         An attribute set of arbitrary values that will be made available as module arguments during the resolution of module `imports`.
 
diff --git a/nixos/modules/config/system-environment.nix b/nixos/modules/config/system-environment.nix
index aaf5e521350f..18c1c42ba576 100644
--- a/nixos/modules/config/system-environment.nix
+++ b/nixos/modules/config/system-environment.nix
@@ -18,7 +18,6 @@ in
   options = {
 
     environment.sessionVariables = lib.mkOption {
-      default = { };
       description = ''
         A set of environment variables used in the global environment.
         These variables will be set by PAM early in the login process.
diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index a7cf7f58df62..016a87cdde37 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -248,7 +248,6 @@ let
 
         pamMount = mkOption {
           type = with types; attrsOf str;
-          default = { };
           description = ''
             Attributes for user's entry in
             {file}`pam_mount.conf.xml`.
@@ -715,7 +714,6 @@ in
     };
 
     users.users = mkOption {
-      default = { };
       type = with types; attrsOf (submodule userOpts);
       example = {
         alice = {
@@ -770,7 +768,6 @@ in
       description = ''
         Users to include in initrd.
       '';
-      default = { };
       type = types.attrsOf (
         types.submodule (
           { name, ... }:
diff --git a/nixos/modules/config/xdg/mime.nix b/nixos/modules/config/xdg/mime.nix
index 59d62a32010b..0d3fdca6fed2 100644
--- a/nixos/modules/config/xdg/mime.nix
+++ b/nixos/modules/config/xdg/mime.nix
@@ -46,7 +46,6 @@ in
 
     xdg.mime.defaultApplications = lib.mkOption {
       type = associationOptions;
-      default = { };
       example = {
         "application/pdf" = "firefox.desktop";
         "image/*" = [
@@ -63,7 +62,6 @@ in
 
     xdg.mime.removedAssociations = lib.mkOption {
       type = associationOptions;
-      default = { };
       example = {
         "audio/*" = [
           "mpv.desktop"
diff --git a/nixos/modules/config/xdg/terminal-exec.nix b/nixos/modules/config/xdg/terminal-exec.nix
index 764a1ee6c087..69950b097826 100644
--- a/nixos/modules/config/xdg/terminal-exec.nix
+++ b/nixos/modules/config/xdg/terminal-exec.nix
@@ -26,7 +26,6 @@ in
       package = mkPackageOption pkgs "xdg-terminal-exec" { };
       settings = mkOption {
         type = with types; attrsOf (listOf str);
-        default = { };
         description = ''
           Configuration options for the Default Terminal Execution Specification.
 
diff --git a/nixos/modules/hardware/iosched.nix b/nixos/modules/hardware/iosched.nix
index 5823249f046c..601c40c9e5a3 100644
--- a/nixos/modules/hardware/iosched.nix
+++ b/nixos/modules/hardware/iosched.nix
@@ -100,7 +100,6 @@ in
 
     scheduler = mkOption {
       type = types.attrsOf udevValue;
-      default = { };
       description = ''
         Assign block I/O scheduler by device name pattern.
 
diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
index 592439b1af3d..670dbcd92683 100644
--- a/nixos/modules/hardware/printers.nix
+++ b/nixos/modules/hardware/printers.nix
@@ -116,7 +116,6 @@ in
                   PageSize = "A4";
                   Duplex = "DuplexNoTumble";
                 };
-                default = { };
                 description = ''
                   Sets PPD options for the printer.
                   {command}`lpoptions [-p printername] -l` shows supported PPD options for the given printer.
diff --git a/nixos/modules/hardware/xpadneo.nix b/nixos/modules/hardware/xpadneo.nix
index 85dcb5a73e33..c8a09645f9ac 100644
--- a/nixos/modules/hardware/xpadneo.nix
+++ b/nixos/modules/hardware/xpadneo.nix
@@ -53,7 +53,6 @@ in
 
     quirks = lib.mkOption {
       type = lib.types.attrsOf (lib.types.ints.u16);
-      default = { };
       example = lib.literalExpression ''
         {
           "11:22:33:44:55:66" = 7; # Applies flags 1 + 2 + 4
@@ -80,7 +79,6 @@ in
           lib.types.str
         ]
       );
-      default = { };
       example = lib.literalExpression ''
         {
           disable_deadzones = 1;
diff --git a/nixos/modules/i18n/input-method/fcitx5.nix b/nixos/modules/i18n/input-method/fcitx5.nix
index 989e5fbf8239..990376e7f9e2 100644
--- a/nixos/modules/i18n/input-method/fcitx5.nix
+++ b/nixos/modules/i18n/input-method/fcitx5.nix
@@ -42,7 +42,6 @@ in
       };
       quickPhraseFiles = lib.mkOption {
         type = with lib.types; attrsOf path;
-        default = { };
         example = lib.literalExpression ''
           {
             words = ./words.mb;
@@ -72,7 +71,6 @@ in
         };
         addons = lib.mkOption {
           type = with lib.types; (attrsOf anything);
-          default = { };
           description = ''
             The addon configures in `conf` folder in ini format with global sections.
             Each item is written to the corresponding file.
diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
index 54f07eb8c48a..a9f5f1061f10 100644
--- a/nixos/modules/image/repart.nix
+++ b/nixos/modules/image/repart.nix
@@ -54,7 +54,6 @@ let
                 };
               };
             });
-          default = { };
           example = lib.literalExpression ''
             {
               "/EFI/BOOT/BOOTX64.EFI".source =
@@ -221,7 +220,6 @@ in
 
     partitions = lib.mkOption {
       type = with lib.types; attrsOf (submodule partitionOptions);
-      default = { };
       example = lib.literalExpression ''
         {
           "10-esp" = {
@@ -252,7 +250,6 @@ in
 
     mkfsOptions = lib.mkOption {
       type = with lib.types; attrsOf (listOf str);
-      default = { };
       example = lib.literalExpression ''
         {
           vfat = [ "-S 512" "-c" ];
diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
index 526f89a00c6a..0c9b7d972154 100644
--- a/nixos/modules/programs/bash/bash.nix
+++ b/nixos/modules/programs/bash/bash.nix
@@ -42,7 +42,6 @@ in
       };
 
       shellAliases = lib.mkOption {
-        default = { };
         description = ''
           Set of aliases for bash shell, which overrides {option}`environment.shellAliases`.
           See {option}`environment.shellAliases` for an option format description.
diff --git a/nixos/modules/programs/bat.nix b/nixos/modules/programs/bat.nix
index 9d220cf7aa1c..ba850f032a8a 100644
--- a/nixos/modules/programs/bat.nix
+++ b/nixos/modules/programs/bat.nix
@@ -86,7 +86,6 @@ in
     };
 
     settings = mkOption {
-      default = { };
       example = {
         theme = "TwoDark";
         italic-text = "always";
diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
index d157da5b1291..1e1365edacfb 100644
--- a/nixos/modules/programs/chromium.nix
+++ b/nixos/modules/programs/chromium.nix
@@ -110,7 +110,6 @@ in
           More information can be found in the Chromium documentation:
           <https://www.chromium.org/administrators/configuring-other-preferences/>
         '';
-        default = { };
         example = lib.literalExpression ''
           {
             "first_run_tabs" = [
diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
index ef8a18bb205a..abede5be475b 100644
--- a/nixos/modules/programs/dconf.nix
+++ b/nixos/modules/programs/dconf.nix
@@ -120,7 +120,6 @@ let
         };
         settings = lib.mkOption {
           type = attrs;
-          default = { };
           description = "An attrset used to generate dconf keyfile.";
           example = literalExpression ''
             with lib.gvariant;
diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
index 7a69c36a03aa..559a61713203 100644
--- a/nixos/modules/programs/firefox.nix
+++ b/nixos/modules/programs/firefox.nix
@@ -68,7 +68,6 @@ in
 
     wrapperConfig = lib.mkOption {
       type = lib.types.attrs;
-      default = { };
       description = "Arguments to pass to Firefox wrapper";
     };
 
diff --git a/nixos/modules/programs/foot/default.nix b/nixos/modules/programs/foot/default.nix
index 68347468e8d8..7ddc13139514 100644
--- a/nixos/modules/programs/foot/default.nix
+++ b/nixos/modules/programs/foot/default.nix
@@ -36,7 +36,6 @@ in
 
     settings = lib.mkOption {
       inherit (settingsFormat) type;
-      default = { };
       description = ''
         Configuration for foot terminal emulator. Further information can be found in {command}`man 5 foot.ini`.
 
diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
index b8e88aa64023..ffb33dffddf4 100644
--- a/nixos/modules/programs/gnupg.nix
+++ b/nixos/modules/programs/gnupg.nix
@@ -84,7 +84,6 @@ in
 
     agent.settings = mkOption {
       type = agentSettingsFormat.type;
-      default = { };
       example = {
         default-cache-ttl = 600;
       };
diff --git a/nixos/modules/programs/htop.nix b/nixos/modules/programs/htop.nix
index 873266a8a002..f3ede0c716c5 100644
--- a/nixos/modules/programs/htop.nix
+++ b/nixos/modules/programs/htop.nix
@@ -44,7 +44,6 @@ in
             bool
           ]))
         ]);
-      default = { };
       example = {
         hide_kernel_threads = true;
         hide_userland_threads = true;
diff --git a/nixos/modules/programs/less.nix b/nixos/modules/programs/less.nix
index 9fc78196eba9..fc3727fed9c6 100644
--- a/nixos/modules/programs/less.nix
+++ b/nixos/modules/programs/less.nix
@@ -60,7 +60,6 @@ in
 
       commands = lib.mkOption {
         type = lib.types.attrsOf lib.types.str;
-        default = { };
         example = {
           h = "noaction 5\\e(";
           l = "noaction 5\\e)";
diff --git a/nixos/modules/programs/msmtp.nix b/nixos/modules/programs/msmtp.nix
index 258f0ddabe41..27273b7e91d6 100644
--- a/nixos/modules/programs/msmtp.nix
+++ b/nixos/modules/programs/msmtp.nix
@@ -28,7 +28,6 @@ in
 
       defaults = lib.mkOption {
         type = lib.types.attrs;
-        default = { };
         example = {
           aliases = "/etc/aliases";
           port = 587;
diff --git a/nixos/modules/programs/neovim.nix b/nixos/modules/programs/neovim.nix
index ab8cd7676669..1cc9485abef8 100644
--- a/nixos/modules/programs/neovim.nix
+++ b/nixos/modules/programs/neovim.nix
@@ -102,7 +102,6 @@ in
     };
 
     runtime = lib.mkOption {
-      default = { };
       example = lib.literalExpression ''
         { "ftplugin/c.vim".text = "setlocal omnifunc=v:lua.vim.lsp.omnifunc"; }
       '';
diff --git a/nixos/modules/programs/nix-required-mounts.nix b/nixos/modules/programs/nix-required-mounts.nix
index 962116c97575..798cc2d5cee1 100644
--- a/nixos/modules/programs/nix-required-mounts.nix
+++ b/nixos/modules/programs/nix-required-mounts.nix
@@ -82,7 +82,6 @@ in
       lib.mkOption {
         type = attrsOf Pattern;
         description = "The hook config, describing which paths to mount for which system features";
-        default = { };
         defaultText = lib.literalExpression ''
           {
             opengl.paths = config.hardware.graphics.extraPackages ++ [
diff --git a/nixos/modules/programs/rush.nix b/nixos/modules/programs/rush.nix
index 782e6da2c2a3..bfc07d6affb8 100644
--- a/nixos/modules/programs/rush.nix
+++ b/nixos/modules/programs/rush.nix
@@ -34,7 +34,6 @@ in
 
     rules = lib.mkOption {
       type = attrsOf lines;
-      default = { };
 
       description = ''
         The rule statement configures a GNU Rush rule. This is a block statement, which means that all
diff --git a/nixos/modules/programs/schroot.nix b/nixos/modules/programs/schroot.nix
index 2092544d2983..750363e0a801 100644
--- a/nixos/modules/programs/schroot.nix
+++ b/nixos/modules/programs/schroot.nix
@@ -86,7 +86,6 @@ in
             };
           }
         );
-        default = { };
         description = "Custom configuration profiles for schroot.";
       };
     };
diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
index d1dae9c10bf6..fa323ddcae5a 100644
--- a/nixos/modules/programs/ssh.nix
+++ b/nixos/modules/programs/ssh.nix
@@ -156,7 +156,6 @@ in
       package = lib.mkPackageOption pkgs "openssh" { };
 
       knownHosts = lib.mkOption {
-        default = { };
         type = lib.types.attrsOf (
           lib.types.submodule (
             {
diff --git a/nixos/modules/programs/thunderbird.nix b/nixos/modules/programs/thunderbird.nix
index b15c1df60943..7ab8c57bb132 100644
--- a/nixos/modules/programs/thunderbird.nix
+++ b/nixos/modules/programs/thunderbird.nix
@@ -38,7 +38,6 @@ in
           int
           str
         ]);
-      default = { };
       description = ''
         Preferences to set from `about:config`.
 
diff --git a/nixos/modules/programs/tsm-client.nix b/nixos/modules/programs/tsm-client.nix
index b85c64f9287b..16bff19c1d92 100644
--- a/nixos/modules/programs/tsm-client.nix
+++ b/nixos/modules/programs/tsm-client.nix
@@ -154,7 +154,6 @@ let
     '';
     servers = mkOption {
       type = attrsOf (submodule serverOptions);
-      default = { };
       example.mainTsmServer = {
         tcpserveraddress = "tsmserver.company.com";
         nodename = "MY-TSM-NODE";
diff --git a/nixos/modules/programs/wayland/dms-shell.nix b/nixos/modules/programs/wayland/dms-shell.nix
index b24253b57c23..75a660475c18 100644
--- a/nixos/modules/programs/wayland/dms-shell.nix
+++ b/nixos/modules/programs/wayland/dms-shell.nix
@@ -172,7 +172,6 @@ in
           };
         }
       );
-      default = { };
       description = "DMS Plugins to install and enable";
       example = lib.literalExpression ''
         {
diff --git a/nixos/modules/programs/wayland/uwsm.nix b/nixos/modules/programs/wayland/uwsm.nix
index 2ed6a643f39a..e54b6b089a65 100644
--- a/nixos/modules/programs/wayland/uwsm.nix
+++ b/nixos/modules/programs/wayland/uwsm.nix
@@ -120,7 +120,6 @@ in
           binPath = "/run/current-system/sw/bin/sway";
         };
       '';
-      default = { };
     };
   };
 
diff --git a/nixos/modules/programs/xfs_quota.nix b/nixos/modules/programs/xfs_quota.nix
index 9fa66b52b5d5..0f9c558cfee3 100644
--- a/nixos/modules/programs/xfs_quota.nix
+++ b/nixos/modules/programs/xfs_quota.nix
@@ -28,7 +28,6 @@ in
 
     programs.xfs_quota = {
       projects = lib.mkOption {
-        default = { };
         type = lib.types.attrsOf (
           lib.types.submodule {
             options = {
diff --git a/nixos/modules/programs/yazi.nix b/nixos/modules/programs/yazi.nix
index 8957ef921a98..c7481c72c752 100644
--- a/nixos/modules/programs/yazi.nix
+++ b/nixos/modules/programs/yazi.nix
@@ -61,7 +61,6 @@ in
           path
           package
         ]);
-      default = { };
       description = ''
         Lua plugins.
 
@@ -82,7 +81,6 @@ in
           path
           package
         ]);
-      default = { };
       description = ''
         Pre-made themes.
 
diff --git a/nixos/modules/programs/zsh/zsh-autosuggestions.nix b/nixos/modules/programs/zsh/zsh-autosuggestions.nix
index 531a9bfadc90..7d13dd97ab01 100644
--- a/nixos/modules/programs/zsh/zsh-autosuggestions.nix
+++ b/nixos/modules/programs/zsh/zsh-autosuggestions.nix
@@ -58,7 +58,6 @@ in
 
     extraConfig = lib.mkOption {
       type = lib.types.attrsOf lib.types.str;
-      default = { };
       description = "Attribute set with additional configuration values";
       example = lib.literalExpression ''
         {
diff --git a/nixos/modules/programs/zsh/zsh-syntax-highlighting.nix b/nixos/modules/programs/zsh/zsh-syntax-highlighting.nix
index c9646d5cee06..23632275ad61 100644
--- a/nixos/modules/programs/zsh/zsh-syntax-highlighting.nix
+++ b/nixos/modules/programs/zsh/zsh-syntax-highlighting.nix
@@ -74,7 +74,6 @@ in
         '';
       };
       styles = lib.mkOption {
-        default = { };
         type = lib.types.attrsOf lib.types.str;
 
         example = lib.literalExpression ''
diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index 2929c9ef09f7..1fe54f71c1aa 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -1026,7 +1026,6 @@ in
       };
 
       certs = lib.mkOption {
-        default = { };
         type =
           with lib.types;
           attrsOf (submodule [
diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
index 12e634c5e2d9..f791c01a55fd 100644
--- a/nixos/modules/security/apparmor.nix
+++ b/nixos/modules/security/apparmor.nix
@@ -80,7 +80,6 @@ in
             };
           }
         );
-        default = { };
       };
       includes = lib.mkOption {
         type = types.attrsOf types.lines;
diff --git a/nixos/modules/security/dhparams.nix b/nixos/modules/security/dhparams.nix
index f1a5eecd98a8..dcafe0b87935 100644
--- a/nixos/modules/security/dhparams.nix
+++ b/nixos/modules/security/dhparams.nix
@@ -68,7 +68,6 @@ in
             coerce = bits: { inherit bits; };
           in
           attrsOf (coercedTo int coerce (submodule paramsSubmodule));
-        default = { };
         example = lib.literalExpression "{ nginx.bits = 3072; }";
         description = ''
           Diffie-Hellman parameters to generate.
diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 7a8eac7f77a7..d40e09ef84d8 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -1687,7 +1687,6 @@ in
     };
 
     security.pam.services = lib.mkOption {
-      default = { };
       type = with lib.types; attrsOf (submodule pamOpts);
       description = ''
         This option defines the PAM services.  A service typically
diff --git a/nixos/modules/services/admin/komodo-periphery.nix b/nixos/modules/services/admin/komodo-periphery.nix
index fde2513dde33..6c2bd87145cb 100644
--- a/nixos/modules/services/admin/komodo-periphery.nix
+++ b/nixos/modules/services/admin/komodo-periphery.nix
@@ -240,7 +240,6 @@ in
 
     environment = lib.mkOption {
       type = lib.types.attrsOf lib.types.str;
-      default = { };
       description = "Environment variables to set for the service.";
       example = {
         RUST_LOG = "komodo=debug";
diff --git a/nixos/modules/services/admin/salt/minion.nix b/nixos/modules/services/admin/salt/minion.nix
index 55a6bacad814..3140b61205ce 100644
--- a/nixos/modules/services/admin/salt/minion.nix
+++ b/nixos/modules/services/admin/salt/minion.nix
@@ -26,7 +26,6 @@ in
       enable = lib.mkEnableOption "Salt configuration management system minion service";
       configuration = lib.mkOption {
         type = lib.types.attrs;
-        default = { };
         description = ''
           Salt minion configuration as Nix attribute set.
           See <https://docs.saltstack.com/en/latest/ref/configuration/minion.html>
diff --git a/nixos/modules/services/amqp/activemq/default.nix b/nixos/modules/services/amqp/activemq/default.nix
index c59cd65fab5c..9d232f62940a 100644
--- a/nixos/modules/services/amqp/activemq/default.nix
+++ b/nixos/modules/services/amqp/activemq/default.nix
@@ -66,7 +66,6 @@ in
       };
       javaProperties = lib.mkOption {
         type = lib.types.attrs;
-        default = { };
         example = lib.literalExpression ''
           {
             "java.net.preferIPv4Stack" = "true";
diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
index 7bd0200e3c02..a0e617089b5a 100644
--- a/nixos/modules/services/audio/alsa.nix
+++ b/nixos/modules/services/audio/alsa.nix
@@ -206,7 +206,6 @@ in
           };
         }
       );
-      default = { };
       example = lib.literalExpression ''
         {
           firefox = { device = "front"; maxVolume = -25.0; };
@@ -239,7 +238,6 @@ in
           };
         }
       );
-      default = { };
       example = lib.literalExpression ''
         {
           soundchip = { driver = "snd_intel_hda"; id = 0; };
@@ -258,7 +256,6 @@ in
 
     deviceAliases = lib.mkOption {
       type = lib.types.attrsOf lib.types.str;
-      default = { };
       example = lib.literalExpression ''
         {
           hdmi1 = "hw:CARD=videocard,DEV=5";
diff --git a/nixos/modules/services/audio/liquidsoap.nix b/nixos/modules/services/audio/liquidsoap.nix
index 5a070a9b2116..6bc713c85d98 100644
--- a/nixos/modules/services/audio/liquidsoap.nix
+++ b/nixos/modules/services/audio/liquidsoap.nix
@@ -44,8 +44,6 @@ in
         one systemd service per stream.
       '';
 
-      default = { };
-
       example = lib.literalExpression ''
         {
           myStream1 = "/etc/liquidsoap/myStream1.liq";
diff --git a/nixos/modules/services/audio/mpdscribble.nix b/nixos/modules/services/audio/mpdscribble.nix
index 0be358f93fbd..6824846ca178 100644
--- a/nixos/modules/services/audio/mpdscribble.nix
+++ b/nixos/modules/services/audio/mpdscribble.nix
@@ -182,7 +182,6 @@ in
         in
         lib.types.attrsOf (lib.types.submodule endpoint)
       );
-      default = { };
       example = {
         "last.fm" = {
           username = "foo";
diff --git a/nixos/modules/services/audio/tts.nix b/nixos/modules/services/audio/tts.nix
index 26f5788c6041..8692570cde60 100644
--- a/nixos/modules/services/audio/tts.nix
+++ b/nixos/modules/services/audio/tts.nix
@@ -68,7 +68,6 @@ in
             }
           )
         );
-        default = { };
         example = literalExpression ''
           {
             english = {
diff --git a/nixos/modules/services/backup/bacula.nix b/nixos/modules/services/backup/bacula.nix
index 5a33da01803d..7ad5064c59d7 100644
--- a/nixos/modules/services/backup/bacula.nix
+++ b/nixos/modules/services/backup/bacula.nix
@@ -533,7 +533,6 @@ in
       };
 
       director = mkOption {
-        default = { };
         description = ''
           This option defines Director resources in Bacula Storage Daemon.
         '';
diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index 6672111ccb80..d2fe0fa62fed 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -360,7 +360,6 @@ in
       to your system path, so that you can perform maintenance easily.
       See also the chapter about BorgBackup in the NixOS manual.
     '';
-    default = { };
     example = lib.literalExpression ''
         { # for a local backup
           rootBackup = {
diff --git a/nixos/modules/services/backup/pgbackrest.nix b/nixos/modules/services/backup/pgbackrest.nix
index 0dfffd73ad73..268c7339f86d 100644
--- a/nixos/modules/services/backup/pgbackrest.nix
+++ b/nixos/modules/services/backup/pgbackrest.nix
@@ -246,7 +246,6 @@ in
                     }
                   )
                 );
-              default = { };
               description = ''
                 An attribute set of database instances as described in:
                 <https://pgbackrest.org/configuration.html#section-stanza>
@@ -293,7 +292,6 @@ in
             };
           };
         });
-      default = { };
       description = ''
         An attribute set of stanzas as described in:
         <https://pgbackrest.org/user-guide.html#quickstart/configure-stanza>
diff --git a/nixos/modules/services/backup/postgresql-wal-receiver.nix b/nixos/modules/services/backup/postgresql-wal-receiver.nix
index 3e021d99bd24..78c713b878c2 100644
--- a/nixos/modules/services/backup/postgresql-wal-receiver.nix
+++ b/nixos/modules/services/backup/postgresql-wal-receiver.nix
@@ -98,7 +98,6 @@ let
 
       environment = lib.mkOption {
         type = with lib.types; attrsOf str;
-        default = { };
         example = lib.literalExpression ''
           {
             PGPASSFILE = "/private/passfile";
@@ -119,7 +118,6 @@ in
     services.postgresqlWalReceiver = {
       receivers = lib.mkOption {
         type = with lib.types; attrsOf (submodule receiverSubmodule);
-        default = { };
         example = lib.literalExpression ''
           {
             main = {
diff --git a/nixos/modules/services/backup/rsnapshot.nix b/nixos/modules/services/backup/rsnapshot.nix
index 280c5f7f6184..2b0e3341f3eb 100644
--- a/nixos/modules/services/backup/rsnapshot.nix
+++ b/nixos/modules/services/backup/rsnapshot.nix
@@ -52,7 +52,6 @@ in
       };
 
       cronIntervals = lib.mkOption {
-        default = { };
         example = {
           hourly = "0 * * * *";
           daily = "50 21 * * *";
diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
index b8b64075b1d5..88ff61efc525 100644
--- a/nixos/modules/services/backup/sanoid.nix
+++ b/nixos/modules/services/backup/sanoid.nix
@@ -216,7 +216,6 @@ in
           options = commonOptions;
         }
       );
-      default = { };
       description = "Templates for datasets.";
     };
 
diff --git a/nixos/modules/services/backup/snapraid.nix b/nixos/modules/services/backup/snapraid.nix
index 13ad8e048edf..26449f7607de 100644
--- a/nixos/modules/services/backup/snapraid.nix
+++ b/nixos/modules/services/backup/snapraid.nix
@@ -16,7 +16,6 @@ in
   options.services.snapraid = with lib.types; {
     enable = lib.mkEnableOption "SnapRAID";
     dataDisks = lib.mkOption {
-      default = { };
       example = {
         d1 = "/mnt/disk1/";
         d2 = "/mnt/disk2/";
diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
index c1cc648d3e58..27c6f911f3c0 100644
--- a/nixos/modules/services/backup/syncoid.nix
+++ b/nixos/modules/services/backup/syncoid.nix
@@ -304,7 +304,6 @@ in
 
               service = lib.mkOption {
                 type = lib.types.attrs;
-                default = { };
                 description = ''
                   Systemd configuration specific to this syncoid service.
                 '';
@@ -325,7 +324,6 @@ in
           }
         )
       );
-      default = { };
       example = lib.literalExpression ''
         {
           "pool/test".target = "root@target:pool/test";
diff --git a/nixos/modules/services/backup/znapzend.nix b/nixos/modules/services/backup/znapzend.nix
index 9e50a63f0dda..37947efd6ee4 100644
--- a/nixos/modules/services/backup/znapzend.nix
+++ b/nixos/modules/services/backup/znapzend.nix
@@ -240,7 +240,6 @@ let
         destinations = lib.mkOption {
           type = lib.types.attrsOf (destType config);
           description = "Additional destinations.";
-          default = { };
           example = lib.literalExpression ''
             {
               local = {
diff --git a/nixos/modules/services/blockchain/ethereum/geth.nix b/nixos/modules/services/blockchain/ethereum/geth.nix
index 92f961ac8be4..2814668f7840 100644
--- a/nixos/modules/services/blockchain/ethereum/geth.nix
+++ b/nixos/modules/services/blockchain/ethereum/geth.nix
@@ -174,7 +174,6 @@ in
   options = {
     services.geth = lib.mkOption {
       type = lib.types.attrsOf (lib.types.submodule gethOpts);
-      default = { };
       description = "Specification of one or more geth instances.";
     };
   };
diff --git a/nixos/modules/services/cluster/druid/default.nix b/nixos/modules/services/cluster/druid/default.nix
index 86fa1e483a25..ae3da6865a37 100644
--- a/nixos/modules/services/cluster/druid/default.nix
+++ b/nixos/modules/services/cluster/druid/default.nix
@@ -62,7 +62,6 @@ let
     };
 
     internalConfig = mkOption {
-      default = { };
       type = types.attrsOf types.anything;
       internal = true;
       description = "Internal Option to add to runtime.properties for ${serviceName}.";
@@ -149,7 +148,6 @@ in
     package = mkPackageOption pkgs "apache-druid" { default = [ "druid" ]; };
 
     commonConfig = mkOption {
-      default = { };
 
       type = types.attrsOf types.anything;
 
diff --git a/nixos/modules/services/cluster/hadoop/default.nix b/nixos/modules/services/cluster/hadoop/default.nix
index 5ec3fc948d65..ad5e51b373ab 100644
--- a/nixos/modules/services/cluster/hadoop/default.nix
+++ b/nixos/modules/services/cluster/hadoop/default.nix
@@ -18,7 +18,6 @@ in
 
   options.services.hadoop = {
     coreSite = lib.mkOption {
-      default = { };
       type = lib.types.attrsOf lib.types.anything;
       example = lib.literalExpression ''
         {
@@ -31,7 +30,6 @@ in
       '';
     };
     coreSiteInternal = lib.mkOption {
-      default = { };
       type = lib.types.attrsOf lib.types.anything;
       internal = true;
       description = ''
@@ -52,7 +50,6 @@ in
       '';
     };
     hdfsSite = lib.mkOption {
-      default = { };
       type = lib.types.attrsOf lib.types.anything;
       example = lib.literalExpression ''
         {
@@ -65,7 +62,6 @@ in
       '';
     };
     hdfsSiteInternal = lib.mkOption {
-      default = { };
       type = lib.types.attrsOf lib.types.anything;
       internal = true;
       description = ''
@@ -94,7 +90,6 @@ in
       '';
     };
     mapredSite = lib.mkOption {
-      default = { };
       type = lib.types.attrsOf lib.types.anything;
       example = lib.literalExpression ''
         {
@@ -131,7 +126,6 @@ in
       '';
     };
     yarnSite = lib.mkOption {
-      default = { };
       type = lib.types.attrsOf lib.types.anything;
       example = lib.literalExpression ''
         {
@@ -144,7 +138,6 @@ in
       '';
     };
     yarnSiteInternal = lib.mkOption {
-      default = { };
       type = lib.types.attrsOf lib.types.anything;
       internal = true;
       description = ''
@@ -153,7 +146,6 @@ in
     };
 
     httpfsSite = lib.mkOption {
-      default = { };
       type = lib.types.attrsOf lib.types.anything;
       example = lib.literalExpression ''
         {
diff --git a/nixos/modules/services/cluster/hadoop/hbase.nix b/nixos/modules/services/cluster/hadoop/hbase.nix
index 0c18c18d1155..6173fedda0ac 100644
--- a/nixos/modules/services/cluster/hadoop/hbase.nix
+++ b/nixos/modules/services/cluster/hadoop/hbase.nix
@@ -34,7 +34,6 @@ let
 
       environment = lib.mkOption {
         type = with lib.types; attrsOf str;
-        default = { };
         example = lib.literalExpression ''
           {
             HBASE_MASTER_OPTS = "-Dcom.sun.management.jmxremote.ssl=true";
@@ -123,7 +122,6 @@ in
       '';
     };
     hbaseSite = lib.mkOption {
-      default = { };
       type = with lib.types; attrsOf anything;
       example = lib.literalExpression ''
         {
diff --git a/nixos/modules/services/cluster/hadoop/hdfs.nix b/nixos/modules/services/cluster/hadoop/hdfs.nix
index 465cf736545a..06b10516e852 100644
--- a/nixos/modules/services/cluster/hadoop/hdfs.nix
+++ b/nixos/modules/services/cluster/hadoop/hdfs.nix
@@ -40,7 +40,6 @@ let
       };
       extraEnv = lib.mkOption {
         type = with lib.types; attrsOf str;
-        default = { };
         description = "Extra environment variables for ${serviceName}";
       };
     }
diff --git a/nixos/modules/services/cluster/hadoop/yarn.nix b/nixos/modules/services/cluster/hadoop/yarn.nix
index 2224d3c016fa..7e189917fd40 100644
--- a/nixos/modules/services/cluster/hadoop/yarn.nix
+++ b/nixos/modules/services/cluster/hadoop/yarn.nix
@@ -28,7 +28,6 @@ let
   };
   extraEnv = lib.mkOption {
     type = with lib.types; attrsOf str;
-    default = { };
     description = "Extra environment variables";
   };
 in
diff --git a/nixos/modules/services/cluster/kubernetes/addon-manager.nix b/nixos/modules/services/cluster/kubernetes/addon-manager.nix
index 38080b6dd20d..569c43c5d173 100644
--- a/nixos/modules/services/cluster/kubernetes/addon-manager.nix
+++ b/nixos/modules/services/cluster/kubernetes/addon-manager.nix
@@ -48,7 +48,6 @@ in
 
     addons = lib.mkOption {
       description = "Kubernetes addons (any kind of Kubernetes resource can be an addon).";
-      default = { };
       type = attrsOf (either attrs (listOf attrs));
       example = lib.literalExpression ''
         {
diff --git a/nixos/modules/services/cluster/patroni/default.nix b/nixos/modules/services/cluster/patroni/default.nix
index 3b3e5d03a35b..8b2beb5e73f3 100644
--- a/nixos/modules/services/cluster/patroni/default.nix
+++ b/nixos/modules/services/cluster/patroni/default.nix
@@ -178,7 +178,6 @@ in
             package
           ])
         );
-      default = { };
       example = {
         PATRONI_REPLICATION_PASSWORD = "/secret/file";
         PATRONI_SUPERUSER_PASSWORD = "/secret/file";
diff --git a/nixos/modules/services/cluster/rancher/default.nix b/nixos/modules/services/cluster/rancher/default.nix
index 929c74c9823d..7877521a9509 100644
--- a/nixos/modules/services/cluster/rancher/default.nix
+++ b/nixos/modules/services/cluster/rancher/default.nix
@@ -718,7 +718,6 @@ let
         autoDeployCharts = lib.mkOption {
           type = lib.types.attrsOf autoDeployChartsModule;
           apply = lib.mapAttrs mkAutoDeployChartManifest;
-          default = { };
           example = lib.literalExpression ''
             {
               harbor = {
diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
index 127f0465b5df..7f2871c1ad51 100644
--- a/nixos/modules/services/computing/slurm/slurm.nix
+++ b/nixos/modules/services/computing/slurm/slurm.nix
@@ -94,7 +94,6 @@ in
               lib.types.int
             ]
           );
-          default = { };
           example = {
             "i" = true;
             "systemd" = true;
diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
index 6c020f8d98dd..6cfe22d37f42 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agents.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agents.nix
@@ -122,7 +122,6 @@ let
 
         hooks = lib.mkOption {
           type = lib.types.attrsOf lib.types.lines;
-          default = { };
           example = lib.literalExpression ''
             {
               environment = '''
diff --git a/nixos/modules/services/continuous-integration/github-runner/options.nix b/nixos/modules/services/continuous-integration/github-runner/options.nix
index 33127890e85b..0ef81bfa0cc9 100644
--- a/nixos/modules/services/continuous-integration/github-runner/options.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/options.nix
@@ -192,7 +192,6 @@
               example = {
                 GIT_CONFIG = "/path/to/git/config";
               };
-              default = { };
             };
 
             serviceOverrides = lib.mkOption {
@@ -205,7 +204,6 @@
                 ProtectHome = false;
                 RestrictAddressFamilies = [ "AF_PACKET" ];
               };
-              default = { };
             };
 
             package = lib.mkPackageOption pkgs "github-runner" { } // {
diff --git a/nixos/modules/services/continuous-integration/gitlab-runner/runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner/runner.nix
index f828008bb9a5..8fdce42ce0ac 100644
--- a/nixos/modules/services/continuous-integration/gitlab-runner/runner.nix
+++ b/nixos/modules/services/continuous-integration/gitlab-runner/runner.nix
@@ -281,7 +281,6 @@ in
     };
     services = mkOption {
       description = "GitLab Runner services.";
-      default = { };
       example = literalExpression ''
         {
           # runner for building in docker via host's nix-daemon
@@ -434,7 +433,6 @@ in
             };
             environmentVariables = mkOption {
               type = types.attrsOf types.str;
-              default = { };
               example = {
                 NAME = "value";
               };
diff --git a/nixos/modules/services/continuous-integration/gocd-agent/default.nix b/nixos/modules/services/continuous-integration/gocd-agent/default.nix
index 2e1173e1cc12..2a5a900d7be4 100644
--- a/nixos/modules/services/continuous-integration/gocd-agent/default.nix
+++ b/nixos/modules/services/continuous-integration/gocd-agent/default.nix
@@ -146,7 +146,6 @@ in
       };
 
       environment = lib.mkOption {
-        default = { };
         type = with lib.types; attrsOf str;
         description = ''
           Additional environment variables to be passed to the Go.CD agent process.
diff --git a/nixos/modules/services/continuous-integration/gocd-server/default.nix b/nixos/modules/services/continuous-integration/gocd-server/default.nix
index 5ca3a1c8bbe3..0ca09e0c46fa 100644
--- a/nixos/modules/services/continuous-integration/gocd-server/default.nix
+++ b/nixos/modules/services/continuous-integration/gocd-server/default.nix
@@ -166,7 +166,6 @@ in
       };
 
       environment = mkOption {
-        default = { };
         type = with types; attrsOf str;
         description = ''
           Additional environment variables to be passed to the gocd-server process.
diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
index 3b194f5a8734..d65f546549fb 100644
--- a/nixos/modules/services/continuous-integration/hydra/default.nix
+++ b/nixos/modules/services/continuous-integration/hydra/default.nix
@@ -212,7 +212,6 @@ in
 
       extraEnv = lib.mkOption {
         type = lib.types.attrsOf lib.types.str;
-        default = { };
         description = "Extra environment variables for Hydra.";
       };
 
diff --git a/nixos/modules/services/continuous-integration/jenkins/default.nix b/nixos/modules/services/continuous-integration/jenkins/default.nix
index e68c2bfd34c8..7cb58b7b653e 100644
--- a/nixos/modules/services/continuous-integration/jenkins/default.nix
+++ b/nixos/modules/services/continuous-integration/jenkins/default.nix
@@ -102,7 +102,6 @@ in
       };
 
       environment = lib.mkOption {
-        default = { };
         type = with lib.types; attrsOf str;
         description = ''
           Additional environment variables to be passed to the jenkins process.
diff --git a/nixos/modules/services/continuous-integration/radicle/ci-broker.nix b/nixos/modules/services/continuous-integration/radicle/ci-broker.nix
index aab0967e5b51..5419e4d586a5 100644
--- a/nixos/modules/services/continuous-integration/radicle/ci-broker.nix
+++ b/nixos/modules/services/continuous-integration/radicle/ci-broker.nix
@@ -98,7 +98,6 @@ in
                   env = lib.mkOption {
                     type = lib.types.attrsOf settingsFormat.type;
                     description = "Environment variables to add when running the adapter.";
-                    default = { };
                   };
                 };
               }
@@ -107,7 +106,6 @@ in
               CI adapters.
               See also the options under [services.radicle.ci.adapters](#opt-services.radicle.ci.adapters.native.instances).
             '';
-            default = { };
           };
 
           triggers = lib.mkOption {
diff --git a/nixos/modules/services/continuous-integration/woodpecker/server.nix b/nixos/modules/services/continuous-integration/woodpecker/server.nix
index 3ab4d9070585..8a37ec3eed2c 100644
--- a/nixos/modules/services/continuous-integration/woodpecker/server.nix
+++ b/nixos/modules/services/continuous-integration/woodpecker/server.nix
@@ -16,7 +16,6 @@ in
       enable = lib.mkEnableOption "the Woodpecker-Server, a CI/CD application for automatic builds, deployments and tests";
       package = lib.mkPackageOption pkgs "woodpecker-server" { };
       environment = lib.mkOption {
-        default = { };
         type = lib.types.attrsOf lib.types.str;
         example = lib.literalExpression ''
           {
diff --git a/nixos/modules/services/databases/cassandra.nix b/nixos/modules/services/databases/cassandra.nix
index 1de66e010677..59a9c3710538 100644
--- a/nixos/modules/services/databases/cassandra.nix
+++ b/nixos/modules/services/databases/cassandra.nix
@@ -282,7 +282,6 @@ in
 
     extraConfig = mkOption {
       type = types.attrs;
-      default = { };
       example = {
         commitlog_sync_batch_window_in_ms = 3;
       };
diff --git a/nixos/modules/services/databases/couchdb.nix b/nixos/modules/services/databases/couchdb.nix
index 1c261fcf4aa0..81d7a742a2bb 100644
--- a/nixos/modules/services/databases/couchdb.nix
+++ b/nixos/modules/services/databases/couchdb.nix
@@ -148,7 +148,6 @@ in
 
       extraConfig = lib.mkOption {
         type = lib.types.attrs;
-        default = { };
         description = "Extra configuration options for CouchDB";
       };
       extraConfigFiles = lib.mkOption {
diff --git a/nixos/modules/services/databases/influxdb2.nix b/nixos/modules/services/databases/influxdb2.nix
index d1aa6d5f673f..913f907e7907 100644
--- a/nixos/modules/services/databases/influxdb2.nix
+++ b/nixos/modules/services/databases/influxdb2.nix
@@ -192,7 +192,6 @@ let
 
         auths = mkOption {
           description = "API tokens to provision for the user in this organization.";
-          default = { };
           type = types.attrsOf (
             types.submodule (
               authSubmod:
@@ -368,7 +367,6 @@ in
               };
             }
           '';
-          default = { };
           type = types.attrsOf organizationSubmodule;
         };
 
diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index 10c50f946af3..d84a6623c965 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -244,7 +244,6 @@ in
               };
               ensurePermissions = lib.mkOption {
                 type = lib.types.attrsOf lib.types.str;
-                default = { };
                 description = ''
                   Permissions to ensure for the user, specified as attribute set.
                   The attribute names specify the database and tables to grant the permissions for,
diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
index b15f3be474b2..8e51b05991a8 100644
--- a/nixos/modules/services/databases/neo4j.nix
+++ b/nixos/modules/services/databases/neo4j.nix
@@ -624,7 +624,6 @@ in
             }
           )
         );
-      default = { };
       description = ''
         Defines the SSL policies for use with Neo4j connectors. Each attribute
         of this set defines a policy, with the attribute name defining the name
diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
index 1fc1ede6313c..57fb1b0766ad 100644
--- a/nixos/modules/services/databases/openldap.nix
+++ b/nixos/modules/services/databases/openldap.nix
@@ -46,7 +46,6 @@ let
               hiddenOptions = lib.mapAttrs (name: attr: attr // { visible = false; }) options;
             in
             lib.types.attrsOf (lib.types.submodule { options = hiddenOptions; });
-          default = { };
           description = "Child entries of the current entry, with recursively the same structure.";
           example = lib.literalExpression ''
             {
diff --git a/nixos/modules/services/databases/pgbouncer.nix b/nixos/modules/services/databases/pgbouncer.nix
index 7aedd0b62085..956038a2d00b 100644
--- a/nixos/modules/services/databases/pgbouncer.nix
+++ b/nixos/modules/services/databases/pgbouncer.nix
@@ -312,7 +312,6 @@ in
           };
           databases = lib.mkOption {
             type = lib.types.attrsOf lib.types.str;
-            default = { };
             example = {
               exampledb = "host=/run/postgresql/ port=5432 auth_user=exampleuser dbname=exampledb sslmode=require";
               bardb = "host=localhost dbname=bazdb";
@@ -325,7 +324,6 @@ in
           };
           users = lib.mkOption {
             type = lib.types.attrsOf lib.types.str;
-            default = { };
             example = {
               user1 = "pool_mode=session";
             };
diff --git a/nixos/modules/services/databases/pgmanage.nix b/nixos/modules/services/databases/pgmanage.nix
index 46967bb4aa5b..311fcc577b50 100644
--- a/nixos/modules/services/databases/pgmanage.nix
+++ b/nixos/modules/services/databases/pgmanage.nix
@@ -54,7 +54,6 @@ in
 
     connections = lib.mkOption {
       type = lib.types.attrsOf lib.types.str;
-      default = { };
       example = {
         nuc-server = "hostaddr=192.168.0.100 port=5432 dbname=postgres";
         mini-server = "hostaddr=127.0.0.1 port=5432 dbname=postgres sslmode=require";
diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
index e44816cf2542..4f85ffe5e4ca 100644
--- a/nixos/modules/services/desktops/geoclue2.nix
+++ b/nixos/modules/services/desktops/geoclue2.nix
@@ -232,7 +232,6 @@ in
 
       appConfig = lib.mkOption {
         type = lib.types.attrsOf appConfigModule;
-        default = { };
         example = lib.literalExpression ''
           "com.github.app" = {
             isAllowed = true;
diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
index b23f93c554a6..bc78b4eb0eb2 100644
--- a/nixos/modules/services/desktops/pipewire/pipewire.nix
+++ b/nixos/modules/services/desktops/pipewire/pipewire.nix
@@ -152,7 +152,6 @@ in
       extraConfig = {
         pipewire = mkOption {
           type = attrsOf json.type;
-          default = { };
           example = {
             "10-clock-rate" = {
               "context.properties" = {
@@ -185,7 +184,6 @@ in
         };
         client = mkOption {
           type = attrsOf json.type;
-          default = { };
           example = {
             "10-no-resample" = {
               "stream.properties" = {
diff --git a/nixos/modules/services/desktops/pipewire/wireplumber.nix b/nixos/modules/services/desktops/pipewire/wireplumber.nix
index b8ba4a0a4e77..f2cbaf8902c4 100644
--- a/nixos/modules/services/desktops/pipewire/wireplumber.nix
+++ b/nixos/modules/services/desktops/pipewire/wireplumber.nix
@@ -76,7 +76,6 @@ in
         # config file not being a JSON object, but a concatenation of JSON objects
         # in sections.
         type = attrsOf (attrsOf json.type);
-        default = { };
         example = literalExpression ''
           {
             "log-level-debug" = {
diff --git a/nixos/modules/services/desktops/system76-scheduler.nix b/nixos/modules/services/desktops/system76-scheduler.nix
index 0d1cc4aa36a3..7d74d750e6ff 100644
--- a/nixos/modules/services/desktops/system76-scheduler.nix
+++ b/nixos/modules/services/desktops/system76-scheduler.nix
@@ -252,7 +252,6 @@ in
             options = schedulerProfile { };
           }
         );
-        default = { };
         example = literalExpression ''
           {
             nix-builds = {
diff --git a/nixos/modules/services/development/athens.nix b/nixos/modules/services/development/athens.nix
index 11dd27109ec1..a843fd406f24 100644
--- a/nixos/modules/services/development/athens.nix
+++ b/nixos/modules/services/development/athens.nix
@@ -872,7 +872,6 @@ in
       description = ''
         Extra configuration options for the athens config file.
       '';
-      default = { };
     };
   };
 
diff --git a/nixos/modules/services/development/jupyter/default.nix b/nixos/modules/services/development/jupyter/default.nix
index 68e36836d6ee..beaee5eb22da 100644
--- a/nixos/modules/services/development/jupyter/default.nix
+++ b/nixos/modules/services/development/jupyter/default.nix
@@ -64,7 +64,6 @@ in
     };
     extraEnvironmentVariables = lib.mkOption {
       description = "Extra environment variables to be set in the runtime context of jupyter notebook";
-      default = { };
       example = lib.literalExpression ''
         {
           PLAYWRIGHT_BROWSERS_PATH = "''${pkgs.playwright-driver.browsers}";
diff --git a/nixos/modules/services/development/jupyter/kernel-options.nix b/nixos/modules/services/development/jupyter/kernel-options.nix
index d96a295b72b1..e5362eff8e3d 100644
--- a/nixos/modules/services/development/jupyter/kernel-options.nix
+++ b/nixos/modules/services/development/jupyter/kernel-options.nix
@@ -68,7 +68,6 @@
 
     extraPaths = lib.mkOption {
       type = lib.types.attrsOf lib.types.path;
-      default = { };
       example = lib.literalExpression ''"{ examples = ''${env.sitePack}/IRkernel/kernelspec/kernel.js"; }'';
       description = ''
         Extra paths to link in kernel directory
diff --git a/nixos/modules/services/development/turborepo-remote-cache.nix b/nixos/modules/services/development/turborepo-remote-cache.nix
index 4b2ca2fdb13c..44404b170b86 100644
--- a/nixos/modules/services/development/turborepo-remote-cache.nix
+++ b/nixos/modules/services/development/turborepo-remote-cache.nix
@@ -40,7 +40,6 @@ in
           ]
         )
       );
-      default = { };
       description = ''
         Environment variables to set.
 
diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
index 7585e14c4a3d..f088a22c5158 100644
--- a/nixos/modules/services/display-managers/gdm.nix
+++ b/nixos/modules/services/display-managers/gdm.nix
@@ -158,7 +158,6 @@ in
 
       settings = lib.mkOption {
         type = settingsFormat.type;
-        default = { };
         example = {
           debug.enable = true;
         };
diff --git a/nixos/modules/services/display-managers/generic.nix b/nixos/modules/services/display-managers/generic.nix
index 0195d33d337c..a0184ad08c23 100644
--- a/nixos/modules/services/display-managers/generic.nix
+++ b/nixos/modules/services/display-managers/generic.nix
@@ -38,7 +38,6 @@ in
 
       environment = lib.mkOption {
         type = with lib.types; attrsOf unspecified;
-        default = { };
         description = "Additional environment variables needed by the display manager.";
       };
     };
diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
index 8d671ca5242f..c6906d56b1b9 100644
--- a/nixos/modules/services/display-managers/ly.nix
+++ b/nixos/modules/services/display-managers/ly.nix
@@ -74,7 +74,6 @@ in
 
       settings = mkOption {
         type = with lib.types; attrsOf iniFmt.lib.types.atom;
-        default = { };
         example = {
           load = false;
           save = false;
diff --git a/nixos/modules/services/display-managers/plasma-login-manager.nix b/nixos/modules/services/display-managers/plasma-login-manager.nix
index 2101873bad93..6a5b78e5831c 100644
--- a/nixos/modules/services/display-managers/plasma-login-manager.nix
+++ b/nixos/modules/services/display-managers/plasma-login-manager.nix
@@ -44,7 +44,6 @@ in
 
     settings = mkOption {
       type = iniFmt.type;
-      default = { };
       example = {
         Users.ReuseSession = false;
       };
diff --git a/nixos/modules/services/display-managers/sddm.nix b/nixos/modules/services/display-managers/sddm.nix
index b960c7e63d8d..07c369208fd8 100644
--- a/nixos/modules/services/display-managers/sddm.nix
+++ b/nixos/modules/services/display-managers/sddm.nix
@@ -242,7 +242,6 @@ in
 
       settings = mkOption {
         type = iniFmt.type;
-        default = { };
         example = {
           Autologin = {
             User = "john";
diff --git a/nixos/modules/services/finance/odoo.nix b/nixos/modules/services/finance/odoo.nix
index 8d7e05dbb7a9..639cc0511e37 100644
--- a/nixos/modules/services/finance/odoo.nix
+++ b/nixos/modules/services/finance/odoo.nix
@@ -46,7 +46,6 @@ in
 
       settings = lib.mkOption {
         type = format.type;
-        default = { };
         description = ''
           Odoo configuration settings. For more details see <https://www.odoo.com/documentation/15.0/administration/install/deploy.html>
         '';
diff --git a/nixos/modules/services/games/archisteamfarm.nix b/nixos/modules/services/games/archisteamfarm.nix
index fab98d4585aa..1464537fb47c 100644
--- a/nixos/modules/services/games/archisteamfarm.nix
+++ b/nixos/modules/services/games/archisteamfarm.nix
@@ -159,7 +159,6 @@ in
               description = ''
                 Additional settings that are documented [here](https://github.com/JustArchiNET/ArchiSteamFarm/wiki/Configuration#bot-config).
               '';
-              default = { };
             };
           };
         }
@@ -176,7 +175,6 @@ in
           };
         };
       };
-      default = { };
     };
   };
 
diff --git a/nixos/modules/services/games/armagetronad.nix b/nixos/modules/services/games/armagetronad.nix
index 17e449beb547..c732d0a1f97b 100644
--- a/nixos/modules/services/games/armagetronad.nix
+++ b/nixos/modules/services/games/armagetronad.nix
@@ -56,7 +56,6 @@ in
     services.armagetronad = {
       servers = mkOption {
         description = "Armagetron server definitions.";
-        default = { };
         type = types.attrsOf (
           types.submodule {
             options = {
diff --git a/nixos/modules/services/games/crossfire-server.nix b/nixos/modules/services/games/crossfire-server.nix
index a858c1ee5c7d..e19a2aae0209 100644
--- a/nixos/modules/services/games/crossfire-server.nix
+++ b/nixos/modules/services/games/crossfire-server.nix
@@ -100,7 +100,6 @@ in
           ''';
         }
       '';
-      default = { };
     };
   };
 
diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
index 550002198de4..c5b73105a5ba 100644
--- a/nixos/modules/services/games/factorio.nix
+++ b/nixos/modules/services/games/factorio.nix
@@ -210,7 +210,6 @@ in
       };
       extraSettings = lib.mkOption {
         type = lib.types.attrs;
-        default = { };
         example = {
           max_players = 64;
         };
diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
index e92db9c1c11a..cb314a30453d 100644
--- a/nixos/modules/services/games/minecraft-server.nix
+++ b/nixos/modules/services/games/minecraft-server.nix
@@ -124,7 +124,6 @@ in
               };
           in
           lib.types.attrsOf minecraftUUID;
-        default = { };
         description = ''
           Whitelisted players, only has an effect when
           {option}`services.minecraft-server.declarative` is
@@ -151,7 +150,6 @@ in
             int
             str
           ]);
-        default = { };
         example = lib.literalExpression ''
           {
             server-port = 43000;
diff --git a/nixos/modules/services/games/minetest-server.nix b/nixos/modules/services/games/minetest-server.nix
index ba473161cc23..77615ea29d1e 100644
--- a/nixos/modules/services/games/minetest-server.nix
+++ b/nixos/modules/services/games/minetest-server.nix
@@ -112,7 +112,6 @@ in
 
       config = lib.mkOption {
         type = lib.types.attrsOf lib.types.anything;
-        default = { };
         description = ''
           Settings to add to the minetest config file.
 
diff --git a/nixos/modules/services/hardware/asusd.nix b/nixos/modules/services/hardware/asusd.nix
index 3a26ca27b8b0..8197b34969a8 100644
--- a/nixos/modules/services/hardware/asusd.nix
+++ b/nixos/modules/services/hardware/asusd.nix
@@ -74,7 +74,6 @@ in
 
         auraConfigs = lib.mkOption {
           type = attrsOf configType;
-          default = { };
           description = ''
             The content of /etc/asusd/aura_<name>.ron.
             See <https://asus-linux.org/manual/asusctl-manual/#led-keyboard-control>.
diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
index 641fa5c3d985..1435f37a6bae 100644
--- a/nixos/modules/services/hardware/bluetooth.nix
+++ b/nixos/modules/services/hardware/bluetooth.nix
@@ -98,7 +98,6 @@ in
 
       network = mkOption {
         type = cfgFmt.type;
-        default = { };
         example = {
           General = {
             DisableSecurity = true;
diff --git a/nixos/modules/services/hardware/kmonad.nix b/nixos/modules/services/hardware/kmonad.nix
index 7f8bc57ba16c..877d1919912e 100644
--- a/nixos/modules/services/hardware/kmonad.nix
+++ b/nixos/modules/services/hardware/kmonad.nix
@@ -218,7 +218,6 @@ in
 
     keyboards = lib.mkOption {
       type = lib.types.attrsOf (lib.types.submodule keyboard);
-      default = { };
       description = "Keyboard configuration.";
     };
 
diff --git a/nixos/modules/services/hardware/rauc.nix b/nixos/modules/services/hardware/rauc.nix
index e42d7d02a5ae..bce5f6c05fe9 100644
--- a/nixos/modules/services/hardware/rauc.nix
+++ b/nixos/modules/services/hardware/rauc.nix
@@ -134,7 +134,6 @@ in
       };
       settings = mkOption {
         type = format.type;
-        default = { };
         description = ''
           Rauc configuration that will be converted to INI. Refer to:
           <https://rauc.readthedocs.io/en/latest/reference.html#sec-ref-slot-config>
diff --git a/nixos/modules/services/hardware/sane_extra_backends/brscan4.nix b/nixos/modules/services/hardware/sane_extra_backends/brscan4.nix
index 9f7716eb4464..a2c25bb4ec5e 100644
--- a/nixos/modules/services/hardware/sane_extra_backends/brscan4.nix
+++ b/nixos/modules/services/hardware/sane_extra_backends/brscan4.nix
@@ -76,7 +76,6 @@ in
     };
 
     hardware.sane.brscan4.netDevices = lib.mkOption {
-      default = { };
       example = {
         office1 = {
           model = "MFC-7860DW";
diff --git a/nixos/modules/services/hardware/thinkfan.nix b/nixos/modules/services/hardware/thinkfan.nix
index d3a321527337..c020337243bd 100644
--- a/nixos/modules/services/hardware/thinkfan.nix
+++ b/nixos/modules/services/hardware/thinkfan.nix
@@ -250,7 +250,6 @@ in
 
       settings = lib.mkOption {
         type = lib.types.attrsOf settingsFormat.type;
-        default = { };
         description = ''
           Thinkfan settings. Use this option to configure thinkfan
           settings not exposed in a NixOS option or to bypass one.
diff --git a/nixos/modules/services/hardware/tlp.nix b/nixos/modules/services/hardware/tlp.nix
index 58d6a4f8e569..6e5587d29bf3 100644
--- a/nixos/modules/services/hardware/tlp.nix
+++ b/nixos/modules/services/hardware/tlp.nix
@@ -42,7 +42,6 @@ in
             str
             (listOf str)
           ]);
-        default = { };
         example = {
           SATA_LINKPWR_ON_BAT = "med_power_with_dipm";
           USB_BLACKLIST_PHONE = 1;
diff --git a/nixos/modules/services/hardware/tuned.nix b/nixos/modules/services/hardware/tuned.nix
index 65a857f4fde8..a674bc6a64ad 100644
--- a/nixos/modules/services/hardware/tuned.nix
+++ b/nixos/modules/services/hardware/tuned.nix
@@ -147,7 +147,6 @@ in
     };
     recommend = lib.mkOption {
       type = recommendFormat.type;
-      default = { };
       description = ''
         TuneD rules for `recommend_profile`, written to
         `/etc/tuned/recommend.conf`.
diff --git a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
index cfcbac10f20e..3dd18c6d57a6 100644
--- a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
+++ b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
@@ -28,7 +28,6 @@ in
     package = mkPackageOption pkgs "wyoming-faster-whisper" { };
 
     servers = mkOption {
-      default = { };
       description = ''
         Attribute set of wyoming-faster-whisper instances to spawn.
       '';
diff --git a/nixos/modules/services/logging/awstats.nix b/nixos/modules/services/logging/awstats.nix
index c11a22b49235..198eaf31ded1 100644
--- a/nixos/modules/services/logging/awstats.nix
+++ b/nixos/modules/services/logging/awstats.nix
@@ -66,7 +66,6 @@ let
 
         extraConfig = lib.mkOption {
           type = lib.types.attrsOf lib.types.str;
-          default = { };
           example = lib.literalExpression ''
             {
               "ValidHTTPCodes" = "404";
diff --git a/nixos/modules/services/logging/filebeat.nix b/nixos/modules/services/logging/filebeat.nix
index 7086990530e1..6b378ce25c7d 100644
--- a/nixos/modules/services/logging/filebeat.nix
+++ b/nixos/modules/services/logging/filebeat.nix
@@ -48,7 +48,6 @@ in
 
           See <https://www.elastic.co/guide/en/beats/filebeat/current/configuration-filebeat-options.html>.
         '';
-        default = { };
         type = types.attrsOf (
           types.submodule (
             { name, ... }:
@@ -103,7 +102,6 @@ in
 
           See <https://www.elastic.co/guide/en/beats/filebeat/current/filebeat-modules.html>.
         '';
-        default = { };
         type = types.attrsOf (
           types.submodule (
             { name, ... }:
diff --git a/nixos/modules/services/logging/logcheck.nix b/nixos/modules/services/logging/logcheck.nix
index ac7221bc0786..59972ea7d7d8 100644
--- a/nixos/modules/services/logging/logcheck.nix
+++ b/nixos/modules/services/logging/logcheck.nix
@@ -200,7 +200,6 @@ in
       };
 
       ignore = lib.mkOption {
-        default = { };
         description = ''
           This option defines extra ignore rules.
         '';
diff --git a/nixos/modules/services/logging/ulogd.nix b/nixos/modules/services/logging/ulogd.nix
index 76fa40284f75..521ea456ca3a 100644
--- a/nixos/modules/services/logging/ulogd.nix
+++ b/nixos/modules/services/logging/ulogd.nix
@@ -34,7 +34,6 @@ in
           };
         };
         type = settingsFormat.type;
-        default = { };
         description = "Configuration for ulogd. See {file}`/share/doc/ulogd/` in `pkgs.ulogd.doc`.";
       };
 
diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
index 50e0e2f2af82..4163cb36fa6d 100644
--- a/nixos/modules/services/mail/mailman.nix
+++ b/nixos/modules/services/mail/mailman.nix
@@ -323,7 +323,6 @@ in
       settings = lib.mkOption {
         description = "Settings for mailman.cfg";
         type = lib.types.attrsOf (lib.types.attrsOf lib.types.str);
-        default = { };
       };
 
       hyperkitty = {
diff --git a/nixos/modules/services/mail/mailpit.nix b/nixos/modules/services/mail/mailpit.nix
index ff9adc0928b7..40c776b73dc9 100644
--- a/nixos/modules/services/mail/mailpit.nix
+++ b/nixos/modules/services/mail/mailpit.nix
@@ -26,7 +26,6 @@ let
 in
 {
   options.services.mailpit.instances = mkOption {
-    default = { };
     type = types.attrsOf (
       types.submodule {
         freeformType = types.attrsOf (
diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
index b4755e209106..6db6e8dba864 100644
--- a/nixos/modules/services/mail/postfix.nix
+++ b/nixos/modules/services/mail/postfix.nix
@@ -858,7 +858,6 @@ in
 
       aliasFiles = lib.mkOption {
         type = lib.types.attrsOf lib.types.path;
-        default = { };
         description = "Aliases' tables to be compiled and placed into /var/lib/postfix/conf.";
       };
 
diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
index 1e8c5bb013fa..f8aff795ca9e 100644
--- a/nixos/modules/services/mail/public-inbox.nix
+++ b/nixos/modules/services/mail/public-inbox.nix
@@ -154,7 +154,6 @@ in
       description = ''
         Inboxes to configure, where attribute names are inbox names.
       '';
-      default = { };
       type = types.attrsOf (
         types.submodule (
           { name, ... }:
diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
index 145f3dc7c69f..4e46ee395f75 100644
--- a/nixos/modules/services/mail/rspamd.nix
+++ b/nixos/modules/services/mail/rspamd.nix
@@ -324,7 +324,6 @@ in
 
       overrides = mkOption {
         type = with types; attrsOf (submodule (configFileModule "overrides"));
-        default = { };
         description = ''
           Overridden configuration files, written into {file}`/etc/rspamd/override.d/{name}`.
         '';
diff --git a/nixos/modules/services/mail/rss2email.nix b/nixos/modules/services/mail/rss2email.nix
index 57f62bcfccfe..d660c74cfcd6 100644
--- a/nixos/modules/services/mail/rss2email.nix
+++ b/nixos/modules/services/mail/rss2email.nix
@@ -40,7 +40,6 @@ in
             int
             bool
           ]);
-        default = { };
         description = ''
           The configuration to give rss2email.
 
diff --git a/nixos/modules/services/mail/stalwart.nix b/nixos/modules/services/mail/stalwart.nix
index 4719f9ccb730..1a01ab7bbee3 100644
--- a/nixos/modules/services/mail/stalwart.nix
+++ b/nixos/modules/services/mail/stalwart.nix
@@ -85,7 +85,6 @@ in
         `%{file:/run/credentials/stalwart.service/VAR_NAME}%`.
       '';
       type = lib.types.attrsOf lib.types.str;
-      default = { };
       example = {
         user_admin_password = "/run/keys/stalwart_admin_password";
       };
diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
index 80de7289bd0a..c2ab912cbd1d 100644
--- a/nixos/modules/services/mail/sympa.nix
+++ b/nixos/modules/services/mail/sympa.nix
@@ -150,7 +150,6 @@ in
                   int
                   bool
                 ]);
-                default = { };
                 example = {
                   default_max_list_members = 3;
                 };
@@ -353,7 +352,6 @@ in
           }
         )
       );
-      default = { };
       example = lib.literalExpression ''
         {
           "list_data/lists.example.org/help" = {
diff --git a/nixos/modules/services/mail/zeyple.nix b/nixos/modules/services/mail/zeyple.nix
index b238ee0efeff..5c9dee3d8544 100644
--- a/nixos/modules/services/mail/zeyple.nix
+++ b/nixos/modules/services/mail/zeyple.nix
@@ -52,7 +52,6 @@ in
 
     settings = lib.mkOption {
       type = ini.type;
-      default = { };
       description = ''
         Zeyple configuration. refer to
         <https://github.com/infertux/zeyple/blob/master/zeyple/zeyple.conf.example>
diff --git a/nixos/modules/services/matrix/maubot.nix b/nixos/modules/services/matrix/maubot.nix
index 44b2379c3def..89a31404a29d 100644
--- a/nixos/modules/services/matrix/maubot.nix
+++ b/nixos/modules/services/matrix/maubot.nix
@@ -151,7 +151,6 @@ in
 
             database_opts = mkOption {
               type = types.attrs;
-              default = { };
               description = ''
                 Additional arguments for asyncpg.create_pool() or sqlite3.connect()
               '';
@@ -223,7 +222,6 @@ in
 
                   postgres_opts = mkOption {
                     type = types.attrs;
-                    default = { };
                     description = ''
                       Overrides for the default database_opts when using a non-default postgres connection URL.
                     '';
diff --git a/nixos/modules/services/matrix/pantalaimon.nix b/nixos/modules/services/matrix/pantalaimon.nix
index edab3dbf39e4..7320ae7f5bda 100644
--- a/nixos/modules/services/matrix/pantalaimon.nix
+++ b/nixos/modules/services/matrix/pantalaimon.nix
@@ -54,7 +54,6 @@ let
 in
 {
   options.services.pantalaimon-headless.instances = lib.mkOption {
-    default = { };
     type = lib.types.attrsOf (lib.types.submodule (import ./pantalaimon-options.nix));
     description = ''
       Declarative instance config.
diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
index 747d762ffe7d..0e2a2f0b73b0 100644
--- a/nixos/modules/services/matrix/synapse.nix
+++ b/nixos/modules/services/matrix/synapse.nix
@@ -1271,7 +1271,6 @@ in
               }
             )
           );
-          default = { };
           example = lib.literalExpression ''
             {
               "federation_sender" = { };
diff --git a/nixos/modules/services/matrix/tuwunel.nix b/nixos/modules/services/matrix/tuwunel.nix
index 2b7fd03ddef4..5109b15abb19 100644
--- a/nixos/modules/services/matrix/tuwunel.nix
+++ b/nixos/modules/services/matrix/tuwunel.nix
@@ -56,7 +56,6 @@ in
     extraEnvironment = lib.mkOption {
       type = lib.types.attrsOf lib.types.str;
       description = "Extra Environment variables to pass to the tuwunel server.";
-      default = { };
       example = {
         RUST_BACKTRACE = "yes";
       };
diff --git a/nixos/modules/services/misc/ananicy.nix b/nixos/modules/services/misc/ananicy.nix
index fb9ebdde6abe..ee96b04763ef 100644
--- a/nixos/modules/services/misc/ananicy.nix
+++ b/nixos/modules/services/misc/ananicy.nix
@@ -40,7 +40,6 @@ in
           bool
           str
         ]);
-      default = { };
       example = {
         apply_nice = false;
       };
diff --git a/nixos/modules/services/misc/angrr.nix b/nixos/modules/services/misc/angrr.nix
index 8f4d31f5905d..0c3b67893802 100644
--- a/nixos/modules/services/misc/angrr.nix
+++ b/nixos/modules/services/misc/angrr.nix
@@ -70,7 +70,6 @@ let
       };
       profile-policies = lib.mkOption {
         type = with lib.types; attrsOf (submodule profilePolicyOptions);
-        default = { };
         description = ''
           Profile GC root policies.
         '';
diff --git a/nixos/modules/services/misc/bees.nix b/nixos/modules/services/misc/bees.nix
index 1bf794988aa5..329f75820af5 100644
--- a/nixos/modules/services/misc/bees.nix
+++ b/nixos/modules/services/misc/bees.nix
@@ -84,7 +84,6 @@ in
     filesystems = lib.mkOption {
       type = with lib.types; attrsOf (submodule fsOptions);
       description = "BTRFS filesystems to run block-level deduplication on.";
-      default = { };
       example = lib.literalExpression ''
         {
           "-" = {
diff --git a/nixos/modules/services/misc/cgminer.nix b/nixos/modules/services/misc/cgminer.nix
index 8bd15895c348..f842c3f4d656 100644
--- a/nixos/modules/services/misc/cgminer.nix
+++ b/nixos/modules/services/misc/cgminer.nix
@@ -88,7 +88,6 @@ in
       };
 
       config = lib.mkOption {
-        default = { };
         type = lib.types.attrsOf (lib.types.either lib.types.bool lib.types.int);
         description = "Additional config";
         example = {
diff --git a/nixos/modules/services/misc/docker-registry.nix b/nixos/modules/services/misc/docker-registry.nix
index d6d8df3b2baf..29780912438e 100644
--- a/nixos/modules/services/misc/docker-registry.nix
+++ b/nixos/modules/services/misc/docker-registry.nix
@@ -108,7 +108,6 @@ in
           log.level = "debug";
         }
       '';
-      default = { };
       type = lib.types.attrs;
     };
 
diff --git a/nixos/modules/services/misc/dysnomia.nix b/nixos/modules/services/misc/dysnomia.nix
index 8880ebbe4aaf..0e66eb48bf3a 100644
--- a/nixos/modules/services/misc/dysnomia.nix
+++ b/nixos/modules/services/misc/dysnomia.nix
@@ -114,7 +114,6 @@ in
 
       properties = lib.mkOption {
         description = "An attribute set in which each attribute represents a machine property. Optionally, these values can be shell substitutions.";
-        default = { };
         type = lib.types.attrs;
       };
 
diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index 4b7fa09bd6cd..3118dc920607 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -404,7 +404,6 @@ in
 
       backup.uploadOptions = mkOption {
         type = types.attrs;
-        default = { };
         example = literalExpression ''
           {
             # Fog storage connection settings, see http://fog.io/storage/
@@ -491,7 +490,6 @@ in
 
       extraDatabaseConfig = mkOption {
         type = types.attrs;
-        default = { };
         description = "Extra configuration in config/database.yml.";
       };
 
diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
index 334133e04cf5..623855922caf 100644
--- a/nixos/modules/services/misc/klipper.nix
+++ b/nixos/modules/services/misc/klipper.nix
@@ -180,7 +180,6 @@ in
 
       firmwares = lib.mkOption {
         description = "Firmwares Klipper should manage";
-        default = { };
         type = lib.types.attrsOf firmwareSubmodule;
         example = {
           mcu = {
diff --git a/nixos/modules/services/misc/moonraker.nix b/nixos/modules/services/misc/moonraker.nix
index 639f9798a627..5c6082a68636 100644
--- a/nixos/modules/services/misc/moonraker.nix
+++ b/nixos/modules/services/misc/moonraker.nix
@@ -82,7 +82,6 @@ in
 
       settings = lib.mkOption {
         type = format.type;
-        default = { };
         example = {
           authorization = {
             trusted_clients = [ "10.0.0.0/24" ];
diff --git a/nixos/modules/services/misc/mqtt2influxdb.nix b/nixos/modules/services/misc/mqtt2influxdb.nix
index 2443a23b2ba6..00bb191620c1 100644
--- a/nixos/modules/services/misc/mqtt2influxdb.nix
+++ b/nixos/modules/services/misc/mqtt2influxdb.nix
@@ -40,7 +40,6 @@ let
       };
       tags = lib.mkOption {
         type = with lib.types; attrsOf str;
-        default = { };
         description = "Tags applied";
       };
     };
diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
index 3f539bccf7dc..cff646ead60a 100644
--- a/nixos/modules/services/misc/n8n.nix
+++ b/nixos/modules/services/misc/n8n.nix
@@ -293,14 +293,12 @@ in
 
                 environment = lib.mkOption {
                   type = with lib.types; attrsOf str;
-                  default = { };
                   description = "Environment variables specific to this task runner.";
                 };
               };
             }
           )
         );
-        default = { };
         defaultText = lib.literalExpression ''
           {
             javascript = {
diff --git a/nixos/modules/services/misc/packagekit.nix b/nixos/modules/services/misc/packagekit.nix
index d55f736b3bed..aa985b31c941 100644
--- a/nixos/modules/services/misc/packagekit.nix
+++ b/nixos/modules/services/misc/packagekit.nix
@@ -62,7 +62,6 @@ in
 
     settings = mkOption {
       type = iniFmt.type;
-      default = { };
       description = "Additional settings passed straight through to PackageKit.conf";
     };
 
diff --git a/nixos/modules/services/misc/pinchflat.nix b/nixos/modules/services/misc/pinchflat.nix
index 919d368d57a5..8429d8621798 100644
--- a/nixos/modules/services/misc/pinchflat.nix
+++ b/nixos/modules/services/misc/pinchflat.nix
@@ -88,7 +88,6 @@ in
               str
             ])
           );
-        default = { };
         example = literalExpression ''
           {
             YT_DLP_WORKER_CONCURRENCY = 1;
diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
index cb132c551cee..f1e1ad9f1d5f 100644
--- a/nixos/modules/services/misc/radicle.nix
+++ b/nixos/modules/services/misc/radicle.nix
@@ -256,7 +256,6 @@ in
         aliases = lib.mkOption {
           type = lib.types.attrsOf lib.types.str;
           description = "Alias and RID pairs to shorten git clone commands for repositories.";
-          default = { };
           example = lib.literalExpression ''
             {
               heartwood = "rad:z3gqcJUoA1n9HaHKufZs5FCSGazv5";
diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
index c017dd333e1a..6a57638b81ef 100644
--- a/nixos/modules/services/misc/redmine.nix
+++ b/nixos/modules/services/misc/redmine.nix
@@ -150,7 +150,6 @@ in
 
       themes = lib.mkOption {
         type = lib.types.attrsOf lib.types.path;
-        default = { };
         description = "Set of themes.";
         example = lib.literalExpression ''
           {
diff --git a/nixos/modules/services/misc/renovate.nix b/nixos/modules/services/misc/renovate.nix
index 7ff2e37d8f41..960466d573fd 100644
--- a/nixos/modules/services/misc/renovate.nix
+++ b/nixos/modules/services/misc/renovate.nix
@@ -58,7 +58,6 @@ in
       example = {
         RENOVATE_TOKEN = "/etc/renovate/token";
       };
-      default = { };
     };
     environment = mkOption {
       type =
@@ -79,7 +78,6 @@ in
       example = {
         LOG_LEVEL = "debug";
       };
-      default = { };
     };
     runtimePackages = mkOption {
       type = with types; listOf package;
diff --git a/nixos/modules/services/misc/rsync.nix b/nixos/modules/services/misc/rsync.nix
index 3303185422b7..e04bca41b954 100644
--- a/nixos/modules/services/misc/rsync.nix
+++ b/nixos/modules/services/misc/rsync.nix
@@ -20,7 +20,6 @@ in
       description = ''
         Synchronization jobs to run.
       '';
-      default = { };
       type = types.attrsOf (
         types.submodule {
           options = {
@@ -61,7 +60,6 @@ in
                     ]
                   )
                 );
-              default = { };
               example = {
                 verbose = true;
                 archive = true;
diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
index 220b3a90bebb..98e1882886e2 100644
--- a/nixos/modules/services/misc/snapper.nix
+++ b/nixos/modules/services/misc/snapper.nix
@@ -208,7 +208,6 @@ in
     };
 
     configs = lib.mkOption {
-      default = { };
       example = lib.literalExpression ''
         {
           home = {
diff --git a/nixos/modules/services/misc/tandoor-recipes.nix b/nixos/modules/services/misc/tandoor-recipes.nix
index 8f8267e294bc..d2a11510a0b6 100644
--- a/nixos/modules/services/misc/tandoor-recipes.nix
+++ b/nixos/modules/services/misc/tandoor-recipes.nix
@@ -68,7 +68,6 @@ in
 
     extraConfig = lib.mkOption {
       type = lib.types.attrs;
-      default = { };
       description = ''
         Extra tandoor recipes config options.
 
diff --git a/nixos/modules/services/misc/taskserver/default.nix b/nixos/modules/services/misc/taskserver/default.nix
index 8e59d884633d..95d57aeefe3c 100644
--- a/nixos/modules/services/misc/taskserver/default.nix
+++ b/nixos/modules/services/misc/taskserver/default.nix
@@ -220,7 +220,6 @@ in
 
       organisations = lib.mkOption {
         type = lib.types.attrsOf (lib.types.submodule orgOptions);
-        default = { };
         example.myShinyOrganisation.users = [
           "alice"
           "bob"
diff --git a/nixos/modules/services/misc/uhub.nix b/nixos/modules/services/misc/uhub.nix
index 07ccf1443346..607bda8b5611 100644
--- a/nixos/modules/services/misc/uhub.nix
+++ b/nixos/modules/services/misc/uhub.nix
@@ -26,7 +26,6 @@ in
   options = {
 
     services.uhub = lib.mkOption {
-      default = { };
       description = "Uhub ADC hub instances";
       type = lib.types.attrsOf (
         lib.types.submodule {
diff --git a/nixos/modules/services/misc/workout-tracker.nix b/nixos/modules/services/misc/workout-tracker.nix
index 0e13ab03c963..62eb6df6c635 100644
--- a/nixos/modules/services/misc/workout-tracker.nix
+++ b/nixos/modules/services/misc/workout-tracker.nix
@@ -44,7 +44,6 @@ in
       settings = lib.mkOption {
         type = types.attrsOf types.str;
 
-        default = { };
         description = ''
           Extra config options.
         '';
diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
index de1028db2557..353b0fe1c385 100644
--- a/nixos/modules/services/monitoring/cockpit.nix
+++ b/nixos/modules/services/monitoring/cockpit.nix
@@ -78,8 +78,6 @@ in
       settings = lib.mkOption {
         type = settingsFormat.type;
 
-        default = { };
-
         description = ''
           Settings for cockpit that will be saved in /etc/cockpit/cockpit.conf.
 
diff --git a/nixos/modules/services/monitoring/datadog-agent.nix b/nixos/modules/services/monitoring/datadog-agent.nix
index 06807261d4cd..4ceb211927fb 100644
--- a/nixos/modules/services/monitoring/datadog-agent.nix
+++ b/nixos/modules/services/monitoring/datadog-agent.nix
@@ -160,7 +160,6 @@ in
     };
 
     extraConfig = lib.mkOption {
-      default = { };
       type = lib.types.attrs;
       description = ''
         Extra configuration options that will be merged into the
diff --git a/nixos/modules/services/monitoring/gitwatch.nix b/nixos/modules/services/monitoring/gitwatch.nix
index 89a4f53c62fe..e8f81a45de05 100644
--- a/nixos/modules/services/monitoring/gitwatch.nix
+++ b/nixos/modules/services/monitoring/gitwatch.nix
@@ -50,7 +50,6 @@ in
       A set of git repositories to watch for. See
       [gitwatch](https://github.com/gitwatch/gitwatch) for more.
     '';
-    default = { };
     example = {
       my-repo = {
         enable = true;
diff --git a/nixos/modules/services/monitoring/glpi-agent.nix b/nixos/modules/services/monitoring/glpi-agent.nix
index 4d0407e1a5f8..5e8f4ceda6dc 100644
--- a/nixos/modules/services/monitoring/glpi-agent.nix
+++ b/nixos/modules/services/monitoring/glpi-agent.nix
@@ -42,7 +42,6 @@ in
 
       settings = lib.mkOption {
         type = settingsType;
-        default = { };
         description = ''
           GLPI Agent configuration options.
           See <https://glpi-agent.readthedocs.io/en/latest/configuration.html> for all available options.
diff --git a/nixos/modules/services/monitoring/goss.nix b/nixos/modules/services/monitoring/goss.nix
index 9ed2a3d078ad..b43977d335a1 100644
--- a/nixos/modules/services/monitoring/goss.nix
+++ b/nixos/modules/services/monitoring/goss.nix
@@ -26,7 +26,6 @@ in
 
       environment = lib.mkOption {
         type = lib.types.attrsOf lib.types.str;
-        default = { };
         example = {
           GOSS_FMT = "json";
           GOSS_LOGLEVEL = "FATAL";
diff --git a/nixos/modules/services/monitoring/karma.nix b/nixos/modules/services/monitoring/karma.nix
index 9646bcc89d6c..efe4da10bf6d 100644
--- a/nixos/modules/services/monitoring/karma.nix
+++ b/nixos/modules/services/monitoring/karma.nix
@@ -26,7 +26,6 @@ in
 
     environment = lib.mkOption {
       type = with lib.types; attrsOf str;
-      default = { };
       description = ''
         Additional environment variables to provide to karma.
       '';
diff --git a/nixos/modules/services/monitoring/metricbeat.nix b/nixos/modules/services/monitoring/metricbeat.nix
index 23326746d6fb..79def51651fd 100644
--- a/nixos/modules/services/monitoring/metricbeat.nix
+++ b/nixos/modules/services/monitoring/metricbeat.nix
@@ -44,7 +44,6 @@ in
 
           See <https://www.elastic.co/guide/en/beats/metricbeat/current/metricbeat-modules.html>.
         '';
-        default = { };
         type = types.attrsOf (
           types.submodule (
             { name, ... }:
diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index 01b632aa7c89..25a9b22967ad 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -176,7 +176,6 @@ in
 
       config = lib.mkOption {
         type = lib.types.attrsOf lib.types.attrs;
-        default = { };
         description = "netdata.conf configuration as nix attributes. cannot be combined with configText.";
         example = lib.literalExpression ''
           global = {
@@ -189,7 +188,6 @@ in
 
       configDir = lib.mkOption {
         type = lib.types.attrsOf lib.types.path;
-        default = { };
         description = ''
           Complete netdata config directory except netdata.conf.
           The default configuration is merged with changes
diff --git a/nixos/modules/services/monitoring/osquery.nix b/nixos/modules/services/monitoring/osquery.nix
index 5f9638ce8992..ed11c4649ba2 100644
--- a/nixos/modules/services/monitoring/osquery.nix
+++ b/nixos/modules/services/monitoring/osquery.nix
@@ -40,7 +40,6 @@ in
     package = lib.mkPackageOption pkgs "osquery" { };
 
     settings = lib.mkOption {
-      default = { };
       description = ''
         Configuration to be written to the osqueryd JSON configuration file.
         To understand the configuration format, refer to <https://osquery.readthedocs.io/en/stable/deployment/configuration/#configuration-components>.
diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index dd8622dae294..8b5d327426ec 100644
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -1518,7 +1518,6 @@ let
       };
       labels = mkOption {
         type = types.attrsOf types.str;
-        default = { };
         description = ''
           Labels assigned to all metrics scraped from the targets.
         '';
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/bitcoin.nix b/nixos/modules/services/monitoring/prometheus/exporters/bitcoin.nix
index 3283a43c24de..58677cdb1044 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/bitcoin.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/bitcoin.nix
@@ -66,7 +66,6 @@ in
 
     extraEnv = mkOption {
       type = types.attrsOf types.str;
-      default = { };
       description = ''
         Extra environment variables for the exporter.
       '';
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/restic.nix b/nixos/modules/services/monitoring/prometheus/exporters/restic.nix
index a4c93ef2161b..7ad06a4aa8be 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/restic.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/restic.nix
@@ -72,7 +72,6 @@ in
           str
           bool
         ]);
-      default = { };
       description = ''
         Options to pass to rclone to control its behavior.
         See <https://rclone.org/docs/#options> for
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/sql.nix b/nixos/modules/services/monitoring/prometheus/exporters/sql.nix
index f6daa2d45257..56fd5835afa3 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/sql.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/sql.nix
@@ -18,7 +18,6 @@ let
     options = with types; {
       jobs = mkOption {
         type = attrsOf (submodule jobOptions);
-        default = { };
         description = "An attrset of metrics scraping jobs to run.";
       };
     };
diff --git a/nixos/modules/services/monitoring/scollector.nix b/nixos/modules/services/monitoring/scollector.nix
index 9ebf852e4a77..bb771ee300b2 100644
--- a/nixos/modules/services/monitoring/scollector.nix
+++ b/nixos/modules/services/monitoring/scollector.nix
@@ -70,7 +70,6 @@ in
 
       collectors = lib.mkOption {
         type = with lib.types; attrsOf (listOf path);
-        default = { };
         example = lib.literalExpression ''{ "0" = [ "''${postgresStats}/bin/collect-stats" ]; }'';
         description = ''
           An attribute set mapping the frequency of collection to a list of
diff --git a/nixos/modules/services/monitoring/thanos.nix b/nixos/modules/services/monitoring/thanos.nix
index 550e00040817..2d401cbed73c 100644
--- a/nixos/modules/services/monitoring/thanos.nix
+++ b/nixos/modules/services/monitoring/thanos.nix
@@ -83,7 +83,6 @@ let
     toArgs = _opt: attrsToArgs opt;
     option = mkOption {
       type = types.attrsOf types.str;
-      default = { };
       description = description;
     };
   };
diff --git a/nixos/modules/services/monitoring/ups.nix b/nixos/modules/services/monitoring/ups.nix
index d0d0021fa2be..b2bf85c2f69a 100644
--- a/nixos/modules/services/monitoring/ups.nix
+++ b/nixos/modules/services/monitoring/ups.nix
@@ -545,7 +545,6 @@ in
       };
 
       users = lib.mkOption {
-        default = { };
         description = ''
           Users that can access upsd. See `man upsd.users`.
         '';
diff --git a/nixos/modules/services/monitoring/zabbix-proxy.nix b/nixos/modules/services/monitoring/zabbix-proxy.nix
index 938c63df7028..8759b48706fd 100644
--- a/nixos/modules/services/monitoring/zabbix-proxy.nix
+++ b/nixos/modules/services/monitoring/zabbix-proxy.nix
@@ -222,7 +222,6 @@ in
             str
             (listOf str)
           ]);
-        default = { };
         description = ''
           Zabbix Proxy configuration. Refer to
           <https://www.zabbix.com/documentation/current/manual/appendix/config/zabbix_proxy>
diff --git a/nixos/modules/services/monitoring/zabbix-server.nix b/nixos/modules/services/monitoring/zabbix-server.nix
index 50a33d26d827..424519c47ad2 100644
--- a/nixos/modules/services/monitoring/zabbix-server.nix
+++ b/nixos/modules/services/monitoring/zabbix-server.nix
@@ -102,7 +102,6 @@ in
       modules = mkOption {
         type = types.attrsOf types.package;
         description = "A set of modules to load.";
-        default = { };
         example = literalExpression ''
           {
             "dummy.so" = pkgs.stdenv.mkDerivation {
diff --git a/nixos/modules/services/network-filesystems/ceph.nix b/nixos/modules/services/network-filesystems/ceph.nix
index 94baa19267a5..199fc53d82fe 100644
--- a/nixos/modules/services/network-filesystems/ceph.nix
+++ b/nixos/modules/services/network-filesystems/ceph.nix
@@ -228,7 +228,6 @@ in
 
     extraConfig = lib.mkOption {
       type = with lib.types; attrsOf str;
-      default = { };
       example = {
         "ms bind ipv6" = "true";
       };
@@ -361,7 +360,6 @@ in
       enable = lib.mkEnableOption "Ceph client configuration";
       extraConfig = lib.mkOption {
         type = with lib.types; attrsOf (attrsOf str);
-        default = { };
         example = lib.literalExpression ''
           {
             # This would create a section for a radosgw daemon named node0 and related
diff --git a/nixos/modules/services/network-filesystems/openafs/client.nix b/nixos/modules/services/network-filesystems/openafs/client.nix
index 5eed8d2a2740..58cda1cf85d7 100644
--- a/nixos/modules/services/network-filesystems/openafs/client.nix
+++ b/nixos/modules/services/network-filesystems/openafs/client.nix
@@ -86,7 +86,6 @@ in
       };
 
       cellServDB = mkOption {
-        default = { };
         type = cellServDBType cfg.cellName;
         description = ''
           This cell's database server records, added to the global
diff --git a/nixos/modules/services/network-filesystems/openafs/server.nix b/nixos/modules/services/network-filesystems/openafs/server.nix
index c050e87170b2..8fc7427ac5c5 100644
--- a/nixos/modules/services/network-filesystems/openafs/server.nix
+++ b/nixos/modules/services/network-filesystems/openafs/server.nix
@@ -238,7 +238,6 @@ in
           };
 
           cellServDB = mkOption {
-            default = { };
             type = cellServDBType cfg.cellName;
             description = ''
               Definition of all cell-local backup database server machines.
diff --git a/nixos/modules/services/network-filesystems/orangefs/server.nix b/nixos/modules/services/network-filesystems/orangefs/server.nix
index c258c9d082c0..630bb800fe91 100644
--- a/nixos/modules/services/network-filesystems/orangefs/server.nix
+++ b/nixos/modules/services/network-filesystems/orangefs/server.nix
@@ -132,7 +132,6 @@ in
 
       servers = lib.mkOption {
         type = with lib.types; attrsOf lib.types.str;
-        default = { };
         example = {
           node1 = "tcp://node1:3334";
           node2 = "tcp://node2:3334";
diff --git a/nixos/modules/services/network-filesystems/tahoe.nix b/nixos/modules/services/network-filesystems/tahoe.nix
index df71aaf4c9d1..bf5c0f4fc4cc 100644
--- a/nixos/modules/services/network-filesystems/tahoe.nix
+++ b/nixos/modules/services/network-filesystems/tahoe.nix
@@ -10,7 +10,6 @@ in
 {
   options.services.tahoe = {
     introducers = lib.mkOption {
-      default = { };
       type =
         with lib.types;
         attrsOf (submodule {
@@ -45,7 +44,6 @@ in
       '';
     };
     nodes = lib.mkOption {
-      default = { };
       type =
         with lib.types;
         attrsOf (submodule {
diff --git a/nixos/modules/services/networking/atalkd.nix b/nixos/modules/services/networking/atalkd.nix
index 329df7e90796..99e83c082036 100644
--- a/nixos/modules/services/networking/atalkd.nix
+++ b/nixos/modules/services/networking/atalkd.nix
@@ -42,7 +42,6 @@ in
           };
         }
       );
-      default = { };
     };
   };
 
diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
index b4d2a458eebf..d2774e793a8c 100644
--- a/nixos/modules/services/networking/avahi-daemon.nix
+++ b/nixos/modules/services/networking/avahi-daemon.nix
@@ -166,7 +166,6 @@ in
 
     extraServiceFiles = lib.mkOption {
       type = with lib.types; attrsOf (either str path);
-      default = { };
       example = lib.literalExpression ''
         {
           ssh = "''${pkgs.avahi}/etc/avahi/services/ssh.service";
diff --git a/nixos/modules/services/networking/ax25/axports.nix b/nixos/modules/services/networking/ax25/axports.nix
index b0cf7aeb6ddc..a8defa4e3527 100644
--- a/nixos/modules/services/networking/ax25/axports.nix
+++ b/nixos/modules/services/networking/ax25/axports.nix
@@ -108,7 +108,6 @@ in
 
     services.ax25.axports = mkOption {
       type = types.attrsOf (types.submodule axportsOpts);
-      default = { };
       description = "Specification of one or more AX.25 ports.";
     };
   };
diff --git a/nixos/modules/services/networking/babeld.nix b/nixos/modules/services/networking/babeld.nix
index cb444af51556..64ee4d9b2d26 100644
--- a/nixos/modules/services/networking/babeld.nix
+++ b/nixos/modules/services/networking/babeld.nix
@@ -62,7 +62,6 @@ in
       };
 
       interfaces = lib.mkOption {
-        default = { };
         description = ''
           A set describing babeld interfaces.
           See {manpage}`babeld(8)` for options.
diff --git a/nixos/modules/services/networking/centrifugo.nix b/nixos/modules/services/networking/centrifugo.nix
index d648f303fb07..9c583eb21135 100644
--- a/nixos/modules/services/networking/centrifugo.nix
+++ b/nixos/modules/services/networking/centrifugo.nix
@@ -30,7 +30,6 @@ in
 
     credentials = lib.mkOption {
       type = lib.types.attrsOf lib.types.path;
-      default = { };
       example = {
         CENTRIFUGO_UNI_GRPC_TLS_KEY = "/run/keys/centrifugo-uni-grpc-tls.key";
       };
diff --git a/nixos/modules/services/networking/cgit.nix b/nixos/modules/services/networking/cgit.nix
index e08c55b6a1cc..a2364f4fa5a7 100644
--- a/nixos/modules/services/networking/cgit.nix
+++ b/nixos/modules/services/networking/cgit.nix
@@ -148,7 +148,6 @@ in
               repos = lib.mkOption {
                 description = "cgit repository settings, see {manpage}`cgitrc(5)`";
                 type = with lib.types; attrsOf (attrsOf settingType);
-                default = { };
                 example = {
                   blah = {
                     path = "/var/lib/git/example";
diff --git a/nixos/modules/services/networking/cjdns.nix b/nixos/modules/services/networking/cjdns.nix
index f095413ff2c6..908f885fa363 100644
--- a/nixos/modules/services/networking/cjdns.nix
+++ b/nixos/modules/services/networking/cjdns.nix
@@ -170,7 +170,6 @@ in
         };
         connectTo = lib.mkOption {
           type = lib.types.attrsOf (lib.types.submodule connectToSubmodule);
-          default = { };
           example = lib.literalExpression ''
             {
               "192.168.1.1:27313" = {
diff --git a/nixos/modules/services/networking/create_ap.nix b/nixos/modules/services/networking/create_ap.nix
index a67f11f2a6ac..504b94f85357 100644
--- a/nixos/modules/services/networking/create_ap.nix
+++ b/nixos/modules/services/networking/create_ap.nix
@@ -20,7 +20,6 @@ in
             bool
             str
           ]);
-        default = { };
         description = ''
           Configuration for `create_ap`.
           See [upstream example configuration](https://raw.githubusercontent.com/lakinduakash/linux-wifi-hotspot/master/src/scripts/create_ap.conf)
diff --git a/nixos/modules/services/networking/fastnetmon-advanced.nix b/nixos/modules/services/networking/fastnetmon-advanced.nix
index 87ed120291f9..887f8e6098a8 100644
--- a/nixos/modules/services/networking/fastnetmon-advanced.nix
+++ b/nixos/modules/services/networking/fastnetmon-advanced.nix
@@ -94,7 +94,6 @@ in
     bgpPeers = mkOption {
       description = "BGP Peers to declaratively load into FastNetMon Advanced";
       type = types.attrsOf settingsFormat.type;
-      default = { };
     };
 
     enableAdvancedTrafficPersistence = mkOption {
diff --git a/nixos/modules/services/networking/fedimintd.nix b/nixos/modules/services/networking/fedimintd.nix
index bd1cf456e728..26833de18332 100644
--- a/nixos/modules/services/networking/fedimintd.nix
+++ b/nixos/modules/services/networking/fedimintd.nix
@@ -221,7 +221,6 @@ in
   options = {
     services.fedimintd = mkOption {
       type = types.attrsOf (types.submodule fedimintdOpts);
-      default = { };
       description = "Specification of one or more fedimintd instances.";
     };
   };
diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index bae968779369..bc3fe21bb8f8 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -292,7 +292,6 @@ in
       };
 
       interfaces = lib.mkOption {
-        default = { };
         type = with lib.types; attrsOf (submodule [ { options = commonOptions; } ]);
         description = ''
           Interface-specific open ports.
diff --git a/nixos/modules/services/networking/firewalld/service.nix b/nixos/modules/services/networking/firewalld/service.nix
index 7c3bfb2f1301..58ccd15208ea 100644
--- a/nixos/modules/services/networking/firewalld/service.nix
+++ b/nixos/modules/services/networking/firewalld/service.nix
@@ -30,7 +30,6 @@ in
     description = ''
       firewalld service configuration files. See {manpage}`firewalld.service(5)`.
     '';
-    default = { };
     type = attrsOf (submodule {
       options = {
         version = mkOption {
diff --git a/nixos/modules/services/networking/firezone/server.nix b/nixos/modules/services/networking/firezone/server.nix
index ea561881ceb2..8ba4cacbf65f 100644
--- a/nixos/modules/services/networking/firezone/server.nix
+++ b/nixos/modules/services/networking/firezone/server.nix
@@ -750,7 +750,6 @@ in
                     };
                   }
                 );
-                default = { };
                 example = {
                   access_vaultwarden = {
                     name = "Allow anyone to access vaultwarden";
@@ -787,7 +786,6 @@ in
                     };
                   }
                 );
-                default = { };
                 example = {
                   users = {
                     name = "Users";
@@ -852,7 +850,6 @@ in
             };
           }
         );
-        default = { };
         example = {
           main = {
             name = "My Account / Organization";
diff --git a/nixos/modules/services/networking/frp.nix b/nixos/modules/services/networking/frp.nix
index f43a102d741d..2b2f976875f4 100644
--- a/nixos/modules/services/networking/frp.nix
+++ b/nixos/modules/services/networking/frp.nix
@@ -79,7 +79,6 @@ in
             };
           }
         );
-        default = { };
         description = ''
           Frp instances.
         '';
diff --git a/nixos/modules/services/networking/ghostunnel.nix b/nixos/modules/services/networking/ghostunnel.nix
index db6a34f63981..876c535819b2 100644
--- a/nixos/modules/services/networking/ghostunnel.nix
+++ b/nixos/modules/services/networking/ghostunnel.nix
@@ -230,7 +230,6 @@ in
         Server mode ghostunnels (TLS listener -> plain TCP/UNIX target)
       '';
       type = types.attrsOf (types.submodule module);
-      default = { };
     };
   };
 
diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
index 3c853f105403..eca85d2d8c1c 100644
--- a/nixos/modules/services/networking/headscale.nix
+++ b/nixos/modules/services/networking/headscale.nix
@@ -344,7 +344,6 @@ in
 
               split = lib.mkOption {
                 type = lib.types.attrsOf (lib.types.listOf lib.types.str);
-                default = { };
                 description = ''
                   Split DNS configuration (map of domains and which DNS server to use for each).
                   See <https://tailscale.com/kb/1054/dns/>.
diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
index f8a7cd2adb25..1f2872871184 100644
--- a/nixos/modules/services/networking/hostapd.nix
+++ b/nixos/modules/services/networking/hostapd.nix
@@ -547,7 +547,6 @@ in
               #### BSS definitions
 
               networks = mkOption {
-                default = { };
                 example = literalExpression ''
                   {
                     wlp2s0 = {
@@ -742,7 +741,6 @@ in
                       };
 
                       dynamicConfigScripts = mkOption {
-                        default = { };
                         type = types.attrsOf types.path;
                         example = literalExpression ''
                           {
diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
index 0518ba882e9a..2c76becd14c8 100644
--- a/nixos/modules/services/networking/i2pd.nix
+++ b/nixos/modules/services/networking/i2pd.nix
@@ -714,7 +714,6 @@ in
       };
 
       inTunnels = mkOption {
-        default = { };
         type = attrsOf (
           submodule (
             { name, ... }:
diff --git a/nixos/modules/services/networking/inadyn.nix b/nixos/modules/services/networking/inadyn.nix
index c194ad7ab673..14594c0664a8 100644
--- a/nixos/modules/services/networking/inadyn.nix
+++ b/nixos/modules/services/networking/inadyn.nix
@@ -154,7 +154,6 @@ in
               type = ints.positive;
             };
             provider = lib.mkOption {
-              default = { };
               description = ''
                 Settings for DDNS providers built-in to inadyn.
 
diff --git a/nixos/modules/services/networking/iscsi/target.nix b/nixos/modules/services/networking/iscsi/target.nix
index 3154271b4dd6..004cdc6e295e 100644
--- a/nixos/modules/services/networking/iscsi/target.nix
+++ b/nixos/modules/services/networking/iscsi/target.nix
@@ -18,7 +18,6 @@ in
 
       config = mkOption {
         type = attrs;
-        default = { };
         description = ''
           Content of /etc/target/saveconfig.json
           This file is normally read and written by targetcli
diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
index cf8ff650eea0..0bf7660bb63b 100644
--- a/nixos/modules/services/networking/iwd.nix
+++ b/nixos/modules/services/networking/iwd.nix
@@ -36,7 +36,6 @@ in
 
     settings = mkOption {
       type = ini.type;
-      default = { };
 
       example = {
         Settings.AutoConnect = true;
diff --git a/nixos/modules/services/networking/jibri/default.nix b/nixos/modules/services/networking/jibri/default.nix
index 861a6713b017..39faac039538 100644
--- a/nixos/modules/services/networking/jibri/default.nix
+++ b/nixos/modules/services/networking/jibri/default.nix
@@ -185,7 +185,6 @@ in
           stripFromRoomDomain = "conference.";
         };
       '';
-      default = { };
       type = attrsOf (
         submodule (
           { name, ... }:
diff --git a/nixos/modules/services/networking/jigasi.nix b/nixos/modules/services/networking/jigasi.nix
index d7a82ba25299..c0c8bb9d1398 100644
--- a/nixos/modules/services/networking/jigasi.nix
+++ b/nixos/modules/services/networking/jigasi.nix
@@ -96,7 +96,6 @@ in
 
     config = lib.mkOption {
       type = attrsOf str;
-      default = { };
       example = lib.literalExpression ''
         {
           "org.jitsi.jigasi.auth.URL" = "XMPP:jitsi-meet.example.com";
diff --git a/nixos/modules/services/networking/jool.nix b/nixos/modules/services/networking/jool.nix
index 2f74081adc31..c72bbc450378 100644
--- a/nixos/modules/services/networking/jool.nix
+++ b/nixos/modules/services/networking/jool.nix
@@ -230,7 +230,6 @@ in
 
     networking.jool.siit = lib.mkOption {
       type = lib.types.attrsOf siitOptions;
-      default = { };
       example = lib.literalExpression ''
         {
           default = {
diff --git a/nixos/modules/services/networking/keepalived/default.nix b/nixos/modules/services/networking/keepalived/default.nix
index 61f9d0b5afd9..1b85c6db19f6 100644
--- a/nixos/modules/services/networking/keepalived/default.nix
+++ b/nixos/modules/services/networking/keepalived/default.nix
@@ -272,7 +272,6 @@ in
             }
           )
         );
-        default = { };
         description = "Declarative vrrp script config";
       };
 
diff --git a/nixos/modules/services/networking/libreswan.nix b/nixos/modules/services/networking/libreswan.nix
index 3db291411509..adbd66702156 100644
--- a/nixos/modules/services/networking/libreswan.nix
+++ b/nixos/modules/services/networking/libreswan.nix
@@ -102,7 +102,6 @@ in
 
       policies = lib.mkOption {
         type = lib.types.attrsOf lib.types.lines;
-        default = { };
         example = lib.literalExpression ''
           { private-or-clear = '''
               # Attempt opportunistic IPsec for the entire Internet
diff --git a/nixos/modules/services/networking/mosquitto.nix b/nixos/modules/services/networking/mosquitto.nix
index f1aeb058a37f..7ccd8c126e83 100644
--- a/nixos/modules/services/networking/mosquitto.nix
+++ b/nixos/modules/services/networking/mosquitto.nix
@@ -238,7 +238,6 @@ let
             Options for the auth plugin. Each key turns into a `auth_opt_*`
              line in the config.
           '';
-          default = { };
         };
       };
     };
@@ -331,7 +330,6 @@ let
           description = ''
             A set of users and their passwords and ACLs.
           '';
-          default = { };
         };
 
         omitPasswordAuth = lib.mkOption {
diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
index 0db9ca9acec6..070e4e28c891 100644
--- a/nixos/modules/services/networking/nebula.nix
+++ b/nixos/modules/services/networking/nebula.nix
@@ -118,7 +118,6 @@ in
 
               staticHostMap = lib.mkOption {
                 type = lib.types.attrsOf (lib.types.listOf (lib.types.str));
-                default = { };
                 description = ''
                   The static host map defines a set of hosts with fixed IP addresses on the internet (or any network).
                   A host can have multiple fixed IP addresses defined here, and nebula will try each when establishing a tunnel.
diff --git a/nixos/modules/services/networking/networkd-dispatcher.nix b/nixos/modules/services/networking/networkd-dispatcher.nix
index eb874447bb3a..5de84b3df94c 100644
--- a/nixos/modules/services/networking/networkd-dispatcher.nix
+++ b/nixos/modules/services/networking/networkd-dispatcher.nix
@@ -24,7 +24,6 @@ in
       '';
 
       rules = mkOption {
-        default = { };
         example = lib.literalExpression ''
           { "restart-tor" = {
               onState = ["routable" "off"];
diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index bfda7a5fbea0..73f29dda7b4d 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -176,7 +176,6 @@ in
               str
             ])
           );
-        default = { };
         description = ''
           Configuration for the [connection] section of NetworkManager.conf.
           Refer to
@@ -191,7 +190,6 @@ in
 
       settings = mkOption {
         type = ini.type;
-        default = { };
         description = ''
           Configuration added to the generated NetworkManager.conf, note that you can overwrite settings with this.
           Refer to
diff --git a/nixos/modules/services/networking/nntp-proxy.nix b/nixos/modules/services/networking/nntp-proxy.nix
index 749500402111..0eac24433308 100644
--- a/nixos/modules/services/networking/nntp-proxy.nix
+++ b/nixos/modules/services/networking/nntp-proxy.nix
@@ -202,7 +202,6 @@ in
           NNTP-Proxy user configuration
         '';
 
-        default = { };
         example = literalExpression ''
           {
             "user1" = {
diff --git a/nixos/modules/services/networking/nsd.nix b/nixos/modules/services/networking/nsd.nix
index 93974196a7bf..82bfee3be3bc 100644
--- a/nixos/modules/services/networking/nsd.nix
+++ b/nixos/modules/services/networking/nsd.nix
@@ -260,7 +260,6 @@ let
         # type here with `zoneConfigs`, since that would set all the attributes
         # to default values, breaking the parent inheriting function.
         type = types.attrsOf types.anything;
-        default = { };
         description = ''
           Children zones inherit all options of their parents. Attributes
           defined in a child will overwrite the ones of its parent. Only
diff --git a/nixos/modules/services/networking/nylon.nix b/nixos/modules/services/networking/nylon.nix
index e7e4e024f8a2..3416839e9d45 100644
--- a/nixos/modules/services/networking/nylon.nix
+++ b/nixos/modules/services/networking/nylon.nix
@@ -150,7 +150,6 @@ in
   options = {
 
     services.nylon = lib.mkOption {
-      default = { };
       description = "Collection of named nylon instances";
       type = with lib.types; attrsOf (submodule nylonOpts);
       internal = true;
diff --git a/nixos/modules/services/networking/openconnect.nix b/nixos/modules/services/networking/openconnect.nix
index 31553df0d6bb..a7dd38e8cf9e 100644
--- a/nixos/modules/services/networking/openconnect.nix
+++ b/nixos/modules/services/networking/openconnect.nix
@@ -84,7 +84,6 @@ let
           Non-key-value options like `deflate` can be used by
           declaring them as booleans, i. e. `deflate = true;`.
         '';
-        default = { };
         example = {
           compression = "stateless";
 
diff --git a/nixos/modules/services/networking/pdns-recursor.nix b/nixos/modules/services/networking/pdns-recursor.nix
index bed9eb636086..e79946e4e8fa 100644
--- a/nixos/modules/services/networking/pdns-recursor.nix
+++ b/nixos/modules/services/networking/pdns-recursor.nix
@@ -146,7 +146,6 @@ in
       example = {
         eth = "[::1]:5353";
       };
-      default = { };
       description = ''
         DNS zones to be forwarded to other recursive servers.
       '';
diff --git a/nixos/modules/services/networking/pppd.nix b/nixos/modules/services/networking/pppd.nix
index ed41512e14df..07fad87c8a46 100644
--- a/nixos/modules/services/networking/pppd.nix
+++ b/nixos/modules/services/networking/pppd.nix
@@ -22,7 +22,6 @@ in
       package = mkPackageOption pkgs "ppp" { };
 
       peers = mkOption {
-        default = { };
         description = "pppd peers.";
         type = types.attrsOf (
           types.submodule (
diff --git a/nixos/modules/services/networking/radicale.nix b/nixos/modules/services/networking/radicale.nix
index 7784f265fffc..61662d23e8d0 100644
--- a/nixos/modules/services/networking/radicale.nix
+++ b/nixos/modules/services/networking/radicale.nix
@@ -52,7 +52,6 @@ in
 
     settings = mkOption {
       type = format.type;
-      default = { };
       description = ''
         Configuration for Radicale. See
         <https://radicale.org/v3.html#configuration>.
diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
index da48474d776c..1c3dee38c425 100644
--- a/nixos/modules/services/networking/searx.nix
+++ b/nixos/modules/services/networking/searx.nix
@@ -155,7 +155,6 @@ in
 
       faviconsSettings = mkOption {
         type = types.attrsOf settingType;
-        default = { };
         example = literalExpression ''
           {
             favicons = {
diff --git a/nixos/modules/services/networking/strongswan-swanctl/param-constructors.nix b/nixos/modules/services/networking/strongswan-swanctl/param-constructors.nix
index 1daef33f52f2..286ff4cd3625 100644
--- a/nixos/modules/services/networking/strongswan-swanctl/param-constructors.nix
+++ b/nixos/modules/services/networking/strongswan-swanctl/param-constructors.nix
@@ -136,7 +136,6 @@ rec {
     _type = "param";
     option = mkOption {
       type = types.attrsOf option;
-      default = { };
       description = description;
     };
     render =
diff --git a/nixos/modules/services/networking/stunnel.nix b/nixos/modules/services/networking/stunnel.nix
index 9ce2451b4231..f0d47ac1a56f 100644
--- a/nixos/modules/services/networking/stunnel.nix
+++ b/nixos/modules/services/networking/stunnel.nix
@@ -162,7 +162,6 @@ in
             verifyChain = false;
           };
         };
-        default = { };
       };
     };
   };
diff --git a/nixos/modules/services/networking/sunshine.nix b/nixos/modules/services/networking/sunshine.nix
index 61c6bdf387b7..51f5bc1c8e1d 100644
--- a/nixos/modules/services/networking/sunshine.nix
+++ b/nixos/modules/services/networking/sunshine.nix
@@ -106,7 +106,6 @@ in
       type = submodule {
         options = {
           env = mkOption {
-            default = { };
             description = ''
               Environment variables to be set for the applications.
             '';
diff --git a/nixos/modules/services/networking/supplicant.nix b/nixos/modules/services/networking/supplicant.nix
index fbbaf6a8dade..f93cdf25d21e 100644
--- a/nixos/modules/services/networking/supplicant.nix
+++ b/nixos/modules/services/networking/supplicant.nix
@@ -202,8 +202,6 @@ in
           };
         });
 
-      default = { };
-
       example = literalExpression ''
         { "wlan0 wlan1" = {
             configFile.path = "/etc/wpa_supplicant.conf";
diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index 90216fc2d88a..860edcde827b 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -515,7 +515,6 @@ in
 
             # folder settings
             folders = mkOption {
-              default = { };
               description = ''
                 Folders which should be shared by Syncthing.
 
diff --git a/nixos/modules/services/networking/tailscale-serve.nix b/nixos/modules/services/networking/tailscale-serve.nix
index afcc9f18592e..f2107a5ac1b3 100644
--- a/nixos/modules/services/networking/tailscale-serve.nix
+++ b/nixos/modules/services/networking/tailscale-serve.nix
@@ -82,7 +82,6 @@ in
           };
         }
       );
-      default = { };
       description = ''
         Services to configure for Tailscale Serve.
 
diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
index eea9edd74bb1..4b505c3cf700 100644
--- a/nixos/modules/services/networking/thelounge.nix
+++ b/nixos/modules/services/networking/thelounge.nix
@@ -66,7 +66,6 @@ in
     };
 
     extraConfig = mkOption {
-      default = { };
       type = types.attrs;
       example = literalExpression ''
         {
diff --git a/nixos/modules/services/networking/tinc.nix b/nixos/modules/services/networking/tinc.nix
index dde5017ee3e6..a378bb264140 100644
--- a/nixos/modules/services/networking/tinc.nix
+++ b/nixos/modules/services/networking/tinc.nix
@@ -233,7 +233,6 @@ in
                   };
 
                   hosts = mkOption {
-                    default = { };
                     type = types.attrsOf types.lines;
                     description = ''
                       The name of the host in the network as well as the configuration for that host.
diff --git a/nixos/modules/services/networking/udp-over-tcp.nix b/nixos/modules/services/networking/udp-over-tcp.nix
index 5f72ece1ce17..870452734667 100644
--- a/nixos/modules/services/networking/udp-over-tcp.nix
+++ b/nixos/modules/services/networking/udp-over-tcp.nix
@@ -260,7 +260,6 @@ in
       description = ''
         Mapping of UDP listening ports to TCP forwarding ports or configurations.
       '';
-      default = { };
     };
   };
 
diff --git a/nixos/modules/services/networking/vdirsyncer.nix b/nixos/modules/services/networking/vdirsyncer.nix
index 46e9a23cfdd0..2f1298607a98 100644
--- a/nixos/modules/services/networking/vdirsyncer.nix
+++ b/nixos/modules/services/networking/vdirsyncer.nix
@@ -144,7 +144,6 @@ in
 
                 general = mkOption {
                   type = types.attrs;
-                  default = { };
                   description = "general configuration";
                 };
 
@@ -167,7 +166,6 @@ in
 
                 storages = mkOption {
                   type = types.attrsOf types.attrs;
-                  default = { };
                   description = "vdirsyncer storage configurations";
                   example = literalExpression ''
                     {
diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
index c3676f56f305..fd2241461713 100644
--- a/nixos/modules/services/networking/webhook.nix
+++ b/nixos/modules/services/networking/webhook.nix
@@ -130,7 +130,6 @@ in
       };
       hooksTemplated = mkOption {
         type = types.attrsOf types.str;
-        default = { };
         example = {
           echo-template = ''
             {
diff --git a/nixos/modules/services/networking/wg-quick.nix b/nixos/modules/services/networking/wg-quick.nix
index 11d621e0c2c6..8c6a009befb6 100644
--- a/nixos/modules/services/networking/wg-quick.nix
+++ b/nixos/modules/services/networking/wg-quick.nix
@@ -408,7 +408,6 @@ in
     networking.wg-quick = {
       interfaces = mkOption {
         description = "Wireguard interfaces.";
-        default = { };
         example = {
           wg0 = {
             address = [ "192.168.20.4/24" ];
diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
index fbe318cdcede..eb8e26253ae3 100644
--- a/nixos/modules/services/networking/wstunnel.nix
+++ b/nixos/modules/services/networking/wstunnel.nix
@@ -422,7 +422,6 @@ in
     clients = lib.mkOption {
       description = "`wstunnel` clients to set up.";
       type = lib.types.attrsOf (lib.types.submodule clientSubmodule);
-      default = { };
       example = {
         "wg-tunnel" = {
           connectTo = "wss://wstunnel.server.com:8443";
diff --git a/nixos/modules/services/networking/x2goserver.nix b/nixos/modules/services/networking/x2goserver.nix
index b5b5b4607b8a..914973664df1 100644
--- a/nixos/modules/services/networking/x2goserver.nix
+++ b/nixos/modules/services/networking/x2goserver.nix
@@ -62,7 +62,6 @@ in
 
     settings = mkOption {
       type = types.attrsOf types.attrs;
-      default = { };
       description = ''
         x2goserver.conf ini configuration as nix attributes. See
         `x2goserver.conf(5)` for details
diff --git a/nixos/modules/services/networking/zeronet.nix b/nixos/modules/services/networking/zeronet.nix
index 9dc737bd7d0d..a8aaf54ed018 100644
--- a/nixos/modules/services/networking/zeronet.nix
+++ b/nixos/modules/services/networking/zeronet.nix
@@ -56,7 +56,6 @@ with lib;
             (listOf str)
           ])
         );
-      default = { };
       example = literalExpression "{ global.tor = enable; }";
 
       description = ''
diff --git a/nixos/modules/services/networking/znc/default.nix b/nixos/modules/services/networking/znc/default.nix
index 7243610d359e..58e34b7b3a14 100644
--- a/nixos/modules/services/networking/znc/default.nix
+++ b/nixos/modules/services/networking/znc/default.nix
@@ -156,7 +156,6 @@ in
 
       config = mkOption {
         type = semanticTypes.zncConf;
-        default = { };
         example = literalExpression ''
           {
             LoadModule = [ "webadmin" "adminlog" ];
diff --git a/nixos/modules/services/search/nominatim.nix b/nixos/modules/services/search/nominatim.nix
index 98c9836040c0..35de07338230 100644
--- a/nixos/modules/services/search/nominatim.nix
+++ b/nixos/modules/services/search/nominatim.nix
@@ -34,7 +34,6 @@ in
     };
 
     settings = lib.mkOption {
-      default = { };
       type = lib.types.attrsOf lib.types.str;
       example = lib.literalExpression ''
         {
diff --git a/nixos/modules/services/security/aesmd.nix b/nixos/modules/services/security/aesmd.nix
index 514a4ca7960b..fcb57245372e 100644
--- a/nixos/modules/services/security/aesmd.nix
+++ b/nixos/modules/services/security/aesmd.nix
@@ -52,7 +52,6 @@ in
     package = mkPackageOption pkgs "sgx-psw" { };
     environment = mkOption {
       type = with types; attrsOf str;
-      default = { };
       description = "Additional environment variables to pass to the AESM service.";
       # Example environment variable for `sgx-azure-dcap-client` provider library
       example = {
diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
index 2ae57fccfb99..516c89f0a402 100644
--- a/nixos/modules/services/security/authelia.nix
+++ b/nixos/modules/services/security/authelia.nix
@@ -117,7 +117,6 @@ let
             If you provide the raw secret rather than the location of a secret file that secret will be preserved in the nix store.
             For more details: <https://www.authelia.com/configuration/methods/secrets/>
           '';
-          default = { };
         };
 
         settings = mkOption {
diff --git a/nixos/modules/services/security/clamav.nix b/nixos/modules/services/security/clamav.nix
index a844c4e78db3..82381704ca96 100644
--- a/nixos/modules/services/security/clamav.nix
+++ b/nixos/modules/services/security/clamav.nix
@@ -58,7 +58,6 @@ in
               str
               (listOf str)
             ]);
-          default = { };
           description = ''
             ClamAV configuration. Refer to <https://linux.die.net/man/5/clamd.conf>,
             for details on supported values.
diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index 4b7361c32f3b..784e96e35cf3 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -533,7 +533,6 @@ in
 
       persons = mkOption {
         description = "Provisioning of kanidm persons";
-        default = { };
         type = types.attrsOf (
           types.submodule {
             options = {
@@ -570,7 +569,6 @@ in
 
       systems.oauth2 = mkOption {
         description = "Provisioning of oauth2 resource servers";
-        default = { };
         type = types.attrsOf (
           types.submodule {
             options = {
@@ -667,7 +665,6 @@ in
                   See [Scope Relations](https://kanidm.github.io/kanidm/stable/integrations/oauth2.html#scope-relationships) for more information.
                 '';
                 type = types.attrsOf (types.listOf types.str);
-                default = { };
               };
 
               removeOrphanedClaimMaps = mkOption {
@@ -700,7 +697,6 @@ in
 
                       valuesByGroup = mkOption {
                         description = "Maps kanidm groups to values for the claim.";
-                        default = { };
                         type = types.attrsOf (types.listOf types.str);
                       };
                     };
diff --git a/nixos/modules/services/security/oauth2-proxy-nginx.nix b/nixos/modules/services/security/oauth2-proxy-nginx.nix
index ee11f6369049..bad267f568f9 100644
--- a/nixos/modules/services/security/oauth2-proxy-nginx.nix
+++ b/nixos/modules/services/security/oauth2-proxy-nginx.nix
@@ -54,7 +54,6 @@ in
           newType = lib.types.attrsOf vhostSubmodule;
         in
         lib.types.coercedTo oldType convertFunc newType;
-      default = { };
       example = {
         "protected.foo.com" = {
           allowed_groups = [ "admins" ];
diff --git a/nixos/modules/services/security/reaction.nix b/nixos/modules/services/security/reaction.nix
index ba0cc6581dbc..98755c445300 100644
--- a/nixos/modules/services/security/reaction.nix
+++ b/nixos/modules/services/security/reaction.nix
@@ -49,7 +49,6 @@ in
               To use the plugins in your module configuration, in `settings.plugins` you can use for e.g. `''${lib.getExe reaction-plugins.reaction-plugin-ipset}`
               See https://reaction.ppom.me/plugins/ to configure plugins.
             '';
-            default = { };
             type = types.attrsOf (
               types.submodule (
                 { name, ... }:
diff --git a/nixos/modules/services/security/vault-agent.nix b/nixos/modules/services/security/vault-agent.nix
index 81f66691eae7..7e8e1fc79407 100644
--- a/nixos/modules/services/security/vault-agent.nix
+++ b/nixos/modules/services/security/vault-agent.nix
@@ -12,7 +12,6 @@ let
       flavour ? pkgName,
     }:
     lib.mkOption {
-      default = { };
       description = ''
         Attribute set of ${flavour} instances.
         Creates independent `${flavour}-''${name}.service` systemd units for each instance defined here.
diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
index 8c2f7aa2e9e8..25b71372debc 100644
--- a/nixos/modules/services/torrent/deluge.nix
+++ b/nixos/modules/services/torrent/deluge.nix
@@ -62,7 +62,6 @@ in
 
         config = lib.mkOption {
           type = lib.types.attrs;
-          default = { };
           example = lib.literalExpression ''
             {
               download_location = "/srv/torrents/";
diff --git a/nixos/modules/services/torrent/magnetico.nix b/nixos/modules/services/torrent/magnetico.nix
index c1c22756f7cc..0320c018b175 100644
--- a/nixos/modules/services/torrent/magnetico.nix
+++ b/nixos/modules/services/torrent/magnetico.nix
@@ -126,7 +126,6 @@ in
 
     web.credentials = lib.mkOption {
       type = lib.types.attrsOf lib.types.str;
-      default = { };
       example = lib.literalExpression ''
         {
           myuser = "$2y$12$YE01LZ8jrbQbx6c0s2hdZO71dSjn2p/O9XsYJpz.5968yCysUgiaG";
diff --git a/nixos/modules/services/video/go2rtc/default.nix b/nixos/modules/services/video/go2rtc/default.nix
index 5f90943fdc2b..452e43e7b50f 100644
--- a/nixos/modules/services/video/go2rtc/default.nix
+++ b/nixos/modules/services/video/go2rtc/default.nix
@@ -70,7 +70,6 @@ in
 
           streams = mkOption {
             type = attrsOf (either str (listOf str));
-            default = { };
             example = literalExpression ''
               {
                 cam1 = "onvif://admin:password@192.168.1.123:2020";
diff --git a/nixos/modules/services/video/v4l2-relayd.nix b/nixos/modules/services/video/v4l2-relayd.nix
index bcf8725c845b..11452ba37219 100644
--- a/nixos/modules/services/video/v4l2-relayd.nix
+++ b/nixos/modules/services/video/v4l2-relayd.nix
@@ -128,7 +128,6 @@ in
 
     instances = mkOption {
       type = with types; attrsOf (submodule instanceOpts);
-      default = { };
       example = literalExpression ''
         {
           example = {
diff --git a/nixos/modules/services/web-apps/agorakit.nix b/nixos/modules/services/web-apps/agorakit.nix
index f338239202b9..7da53260064c 100644
--- a/nixos/modules/services/web-apps/agorakit.nix
+++ b/nixos/modules/services/web-apps/agorakit.nix
@@ -252,7 +252,6 @@ in
               })
           )
         );
-      default = { };
       example = ''
         {
           ALLOWED_IFRAME_HOSTS = "https://example.com";
diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
index ceaaab442637..796bdcedabf7 100644
--- a/nixos/modules/services/web-apps/bookstack.nix
+++ b/nixos/modules/services/web-apps/bookstack.nix
@@ -326,7 +326,6 @@ in
           lib.types.bool
         ]
       );
-      default = { };
       defaultText = ''
         {
           "pm" = "dynamic";
diff --git a/nixos/modules/services/web-apps/code-server.nix b/nixos/modules/services/web-apps/code-server.nix
index 6754ac8234bc..f07279c1f50e 100644
--- a/nixos/modules/services/web-apps/code-server.nix
+++ b/nixos/modules/services/web-apps/code-server.nix
@@ -40,7 +40,6 @@ in
         description = ''
           Additional environment variables to pass to code-server.
         '';
-        default = { };
         example = {
           PKG_CONFIG_PATH = "/run/current-system/sw/lib/pkgconfig";
         };
diff --git a/nixos/modules/services/web-apps/davis.nix b/nixos/modules/services/web-apps/davis.nix
index feb13b8bf87c..1715d07b9ca3 100644
--- a/nixos/modules/services/web-apps/davis.nix
+++ b/nixos/modules/services/web-apps/davis.nix
@@ -132,7 +132,6 @@ in
             )
         )
       );
-      default = { };
 
       example = "";
       description = "";
diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
index 8d49078e846a..8c6419bb62c3 100644
--- a/nixos/modules/services/web-apps/dokuwiki.nix
+++ b/nixos/modules/services/web-apps/dokuwiki.nix
@@ -458,7 +458,6 @@ in
 
       sites = mkOption {
         type = types.attrsOf (types.submodule siteOpts);
-        default = { };
         description = "Specification of one or more DokuWiki sites to serve";
       };
 
diff --git a/nixos/modules/services/web-apps/dolibarr.nix b/nixos/modules/services/web-apps/dolibarr.nix
index 4fb38767849b..2017721a0e3d 100644
--- a/nixos/modules/services/web-apps/dolibarr.nix
+++ b/nixos/modules/services/web-apps/dolibarr.nix
@@ -218,7 +218,6 @@ in
           int
           str
         ]));
-      default = { };
       description = "Dolibarr settings, see <https://github.com/Dolibarr/dolibarr/blob/develop/htdocs/conf/conf.php.example> for details.";
     };
 
diff --git a/nixos/modules/services/web-apps/fider.nix b/nixos/modules/services/web-apps/fider.nix
index f79138a87114..74c5af982f3f 100644
--- a/nixos/modules/services/web-apps/fider.nix
+++ b/nixos/modules/services/web-apps/fider.nix
@@ -38,7 +38,6 @@ in
 
       environment = lib.mkOption {
         type = lib.types.attrsOf lib.types.str;
-        default = { };
         example = {
           PORT = "31213";
           BASE_URL = "https://fider.example.com";
diff --git a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
index e62d0d1de40e..d2012ef6abda 100644
--- a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
+++ b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
@@ -146,7 +146,6 @@ in
           lib.types.bool
         ]
       );
-      default = { };
       defaultText = lib.literalExpression ''
         {
           "pm" = "dynamic";
diff --git a/nixos/modules/services/web-apps/firefly-iii.nix b/nixos/modules/services/web-apps/firefly-iii.nix
index 8c88dcf1a561..9239755e54aa 100644
--- a/nixos/modules/services/web-apps/firefly-iii.nix
+++ b/nixos/modules/services/web-apps/firefly-iii.nix
@@ -148,7 +148,6 @@ in
           lib.types.bool
         ]
       );
-      default = { };
       defaultText = ''
         {
           "pm" = "dynamic";
diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
index 6dc6c26bc089..51d3a3cc6f34 100644
--- a/nixos/modules/services/web-apps/gancio.nix
+++ b/nixos/modules/services/web-apps/gancio.nix
@@ -136,7 +136,6 @@ in
 
     userLocale = mkOption {
       type = with types; attrsOf (attrsOf (attrsOf str));
-      default = { };
       example = {
         en.register.description = "My new registration page description";
       };
diff --git a/nixos/modules/services/web-apps/gerrit.nix b/nixos/modules/services/web-apps/gerrit.nix
index 1ecfb0957960..bf40506ede02 100644
--- a/nixos/modules/services/web-apps/gerrit.nix
+++ b/nixos/modules/services/web-apps/gerrit.nix
@@ -106,7 +106,6 @@ in
 
       replicationSettings = lib.mkOption {
         type = gitIniType;
-        default = { };
         description = ''
           Replication configuration. This will be generated to the
           `etc/replication.config` file.
diff --git a/nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix b/nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix
index 08a14db68db3..be655aa619eb 100644
--- a/nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix
+++ b/nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix
@@ -36,7 +36,6 @@ in
 
     libraryPaths = mkOption {
       type = attrsOf package;
-      default = { };
       description = ''
         Libraries to add to the Icingaweb2 library path.
         The name of the attribute is the name of the library, the value
@@ -69,7 +68,6 @@ in
 
     modulePackages = mkOption {
       type = attrsOf package;
-      default = { };
       example = literalExpression ''
         {
           "snow" = icingaweb2Modules.theme-snow;
diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
index 18da068fa5c6..5913f4eb790a 100644
--- a/nixos/modules/services/web-apps/jitsi-meet.nix
+++ b/nixos/modules/services/web-apps/jitsi-meet.nix
@@ -66,7 +66,6 @@ in
 
     config = mkOption {
       type = attrs;
-      default = { };
       example = literalExpression ''
         {
           enableWelcomePage = false;
@@ -93,7 +92,6 @@ in
 
     interfaceConfig = mkOption {
       type = attrs;
-      default = { };
       example = literalExpression ''
         {
           SHOW_JITSI_WATERMARK = false;
diff --git a/nixos/modules/services/web-apps/kanboard.nix b/nixos/modules/services/web-apps/kanboard.nix
index 4f541a712853..301d4bbc4ea9 100644
--- a/nixos/modules/services/web-apps/kanboard.nix
+++ b/nixos/modules/services/web-apps/kanboard.nix
@@ -46,8 +46,6 @@ in
           bool
         ]);
 
-      default = { };
-
       description = ''
         Customize the default settings, refer to <https://github.com/kanboard/kanboard/blob/main/config.default.php>
         for details on supported values.
@@ -90,8 +88,6 @@ in
           bool
         ]);
 
-      default = { };
-
       description = ''
         Options for kanboard's PHPFPM pool.
       '';
diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
index 9294f9f555bd..3d50944bf8c8 100644
--- a/nixos/modules/services/web-apps/keycloak.nix
+++ b/nixos/modules/services/web-apps/keycloak.nix
@@ -284,7 +284,6 @@ in
 
       themes = mkOption {
         type = attrsOf package;
-        default = { };
         description = ''
           Additional theme packages for Keycloak. Each theme is linked into
           subdirectory with a corresponding attribute name.
diff --git a/nixos/modules/services/web-apps/lasuite-meet.nix b/nixos/modules/services/web-apps/lasuite-meet.nix
index 32fe78e29647..957f4d7857a9 100644
--- a/nixos/modules/services/web-apps/lasuite-meet.nix
+++ b/nixos/modules/services/web-apps/lasuite-meet.nix
@@ -146,7 +146,6 @@ in
 
       settings = mkOption {
         type = types.attrs;
-        default = { };
         description = ''
           Settings to pass to the livekit server.
 
diff --git a/nixos/modules/services/web-apps/lauti.nix b/nixos/modules/services/web-apps/lauti.nix
index a804e1943743..585d6e1ff53a 100644
--- a/nixos/modules/services/web-apps/lauti.nix
+++ b/nixos/modules/services/web-apps/lauti.nix
@@ -36,7 +36,6 @@ in
 
     settings = mkOption {
       type = types.attrsOf types.str;
-      default = { };
       description = ''
         Settings to configure web service. See
         <https://codeberg.org/Klasse-Methode/lauti/src/branch/main/DEPLOYMENT.md>
diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
index 932f81404af3..51a4933fa16b 100644
--- a/nixos/modules/services/web-apps/librechat.nix
+++ b/nixos/modules/services/web-apps/librechat.nix
@@ -50,7 +50,6 @@ in
 
     credentials = lib.mkOption {
       type = lib.types.attrsOf lib.types.path;
-      default = { };
       example = {
         CREDS_KEY = "/run/secrets/creds_key";
       };
diff --git a/nixos/modules/services/web-apps/libretranslate.nix b/nixos/modules/services/web-apps/libretranslate.nix
index a0f11dd1a61e..410c0acf592b 100644
--- a/nixos/modules/services/web-apps/libretranslate.nix
+++ b/nixos/modules/services/web-apps/libretranslate.nix
@@ -114,7 +114,6 @@ in
               ]))
             ])
           );
-        default = { };
         example = {
           debug = true;
           disable-files-translation = true;
diff --git a/nixos/modules/services/web-apps/linkwarden.nix b/nixos/modules/services/web-apps/linkwarden.nix
index 500961ea6465..a0f994e43890 100644
--- a/nixos/modules/services/web-apps/linkwarden.nix
+++ b/nixos/modules/services/web-apps/linkwarden.nix
@@ -92,7 +92,6 @@ in
 
     environment = mkOption {
       type = types.attrsOf types.str;
-      default = { };
       example = {
         PAGINATION_TAKE_COUNT = "50";
       };
@@ -123,7 +122,6 @@ in
         POSTGRES_PASSWORD = "/run/secrets/linkwarden_postgres_passwd";
         NEXTAUTH_SECRET = "/run/secrets/linkwarden_secret";
       };
-      default = { };
       description = ''
         Attribute set containing paths to files to add to the environment of linkwarden.
         The files are not added to the nix store, so they can be used to pass secrets to linkwarden.
diff --git a/nixos/modules/services/web-apps/lubelogger.nix b/nixos/modules/services/web-apps/lubelogger.nix
index f51101b3f89d..b68dabda2d3d 100644
--- a/nixos/modules/services/web-apps/lubelogger.nix
+++ b/nixos/modules/services/web-apps/lubelogger.nix
@@ -52,7 +52,6 @@ in
 
       settings = lib.mkOption {
         type = with lib.types; attrsOf str;
-        default = { };
         example = {
           LUBELOGGER_ALLOWED_FILE_EXTENSIONS = "";
           LUBELOGGER_LOGO_URL = "";
diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 055d346129b1..dd88df438b31 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -706,7 +706,6 @@ in
 
       extraConfig = lib.mkOption {
         type = lib.types.attrs;
-        default = { };
         description = ''
           Extra environment variables to pass to all mastodon services.
         '';
diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
index e692865cb6c2..3445a7e48b61 100644
--- a/nixos/modules/services/web-apps/mealie.nix
+++ b/nixos/modules/services/web-apps/mealie.nix
@@ -28,7 +28,6 @@ in
 
     settings = lib.mkOption {
       type = with lib.types; attrsOf anything;
-      default = { };
       description = ''
         Configuration of the Mealie service.
 
diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
index df55e36c4127..541c65c1a10a 100644
--- a/nixos/modules/services/web-apps/mediawiki.nix
+++ b/nixos/modules/services/web-apps/mediawiki.nix
@@ -376,7 +376,6 @@ in
       };
 
       extensions = mkOption {
-        default = { };
         type = types.attrsOf (types.nullOr types.path);
         description = ''
           Attribute set of paths whose content is copied to the {file}`extensions`
diff --git a/nixos/modules/services/web-apps/monica.nix b/nixos/modules/services/web-apps/monica.nix
index e1a6e5b8979b..efd53f86db0d 100644
--- a/nixos/modules/services/web-apps/monica.nix
+++ b/nixos/modules/services/web-apps/monica.nix
@@ -254,7 +254,6 @@ in
               })
           )
         );
-      default = { };
       example = ''
         {
           ALLOWED_IFRAME_HOSTS = "https://example.com";
diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index c789e139d082..0ec16bd90320 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -461,7 +461,6 @@ in
               bool
             ])
           );
-        default = { };
         description = ".env settings for Movim. Secrets should use `secretFile` option instead. `null`s will be culled.";
       };
 
@@ -558,7 +557,6 @@ in
             str
             bool
           ]);
-        default = { };
         description = "Options for Movim’s PHP-FPM pool.";
       };
     };
diff --git a/nixos/modules/services/web-apps/nextcloud-whiteboard-server.nix b/nixos/modules/services/web-apps/nextcloud-whiteboard-server.nix
index ff95f54506f5..3dfb5b689080 100644
--- a/nixos/modules/services/web-apps/nextcloud-whiteboard-server.nix
+++ b/nixos/modules/services/web-apps/nextcloud-whiteboard-server.nix
@@ -24,7 +24,6 @@ in
 
     settings = mkOption {
       type = types.attrsOf types.str;
-      default = { };
       description = ''
         Settings to configure backend server. Especially the Nextcloud host
         url has to be set. The required environment variable `JWT_SECRET_KEY`
diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 643f702035cd..ee2d5ef1c60c 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -400,7 +400,6 @@ in
           absolute = true;
         }
       );
-      default = { };
       description = ''
         Secret files to read into entries in `config.php`.
         This uses `nix_read_secret` and LoadCredential to read the contents of the file into the entry in `config.php`.
@@ -413,7 +412,6 @@ in
     };
     extraApps = lib.mkOption {
       type = lib.types.attrsOf lib.types.package;
-      default = { };
       description = ''
         Extra apps to install. Should be an attrSet of appid to packages generated by fetchNextcloudApp.
         The appid must be identical to the "id" value in the apps appinfo/info.xml.
@@ -1092,7 +1090,6 @@ in
           };
           mail_smtpstreamoptions = lib.mkOption {
             type = lib.types.attrsOf (lib.types.attrsOf lib.types.anything);
-            default = { };
             description = ''
               This depends on `mail_smtpmode`. Array of additional streams options that will be passed to underlying Swift mailer implementation.
             '';
diff --git a/nixos/modules/services/web-apps/node-red.nix b/nixos/modules/services/web-apps/node-red.nix
index bea41d241396..d0f52545b59d 100644
--- a/nixos/modules/services/web-apps/node-red.nix
+++ b/nixos/modules/services/web-apps/node-red.nix
@@ -90,7 +90,6 @@ in
 
     define = mkOption {
       type = types.attrs;
-      default = { };
       description = "List of settings.js overrides to pass via -D to Node-RED.";
       example = literalExpression ''
         {
diff --git a/nixos/modules/services/web-apps/ocis.nix b/nixos/modules/services/web-apps/ocis.nix
index 5592350766dc..db902ce4740e 100644
--- a/nixos/modules/services/web-apps/ocis.nix
+++ b/nixos/modules/services/web-apps/ocis.nix
@@ -96,7 +96,6 @@ in
 
       environment = lib.mkOption {
         type = types.attrsOf types.str;
-        default = { };
         description = ''
           Extra config options.
 
diff --git a/nixos/modules/services/web-apps/openvscode-server.nix b/nixos/modules/services/web-apps/openvscode-server.nix
index f8d072f511cd..abc774a6d772 100644
--- a/nixos/modules/services/web-apps/openvscode-server.nix
+++ b/nixos/modules/services/web-apps/openvscode-server.nix
@@ -30,7 +30,6 @@ in
         description = ''
           Additional environment variables to pass to openvscode-server.
         '';
-        default = { };
         example = {
           PKG_CONFIG_PATH = "/run/current-system/sw/lib/pkgconfig";
         };
diff --git a/nixos/modules/services/web-apps/part-db.nix b/nixos/modules/services/web-apps/part-db.nix
index b4b128dfa03d..05359c9b00c9 100644
--- a/nixos/modules/services/web-apps/part-db.nix
+++ b/nixos/modules/services/web-apps/part-db.nix
@@ -70,7 +70,6 @@ in
           lib.types.bool
         ]
       );
-      default = { };
       defaultText = ''
         {
           "pm" = "dynamic";
diff --git a/nixos/modules/services/web-apps/pdfding.nix b/nixos/modules/services/web-apps/pdfding.nix
index db64efb4371d..13685de5cfb3 100644
--- a/nixos/modules/services/web-apps/pdfding.nix
+++ b/nixos/modules/services/web-apps/pdfding.nix
@@ -122,7 +122,6 @@ in
 
     extraEnvironment = mkOption {
       type = types.attrsOf types.str;
-      default = { };
       description = "Additional environment variables";
     };
 
diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
index 8c497720656a..831355359dfd 100644
--- a/nixos/modules/services/web-apps/photoprism.nix
+++ b/nixos/modules/services/web-apps/photoprism.nix
@@ -104,7 +104,6 @@ in
 
     settings = lib.mkOption {
       type = lib.types.attrsOf lib.types.str;
-      default = { };
       description = ''
         See [the getting-started guide](https://docs.photoprism.app/getting-started/config-options/) for available options.
       '';
diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
index 23a63607b8ec..8882346eed5d 100644
--- a/nixos/modules/services/web-apps/pixelfed.nix
+++ b/nixos/modules/services/web-apps/pixelfed.nix
@@ -200,7 +200,6 @@ in
             str
             bool
           ]);
-        default = { };
 
         description = ''
           Options for Pixelfed's PHP-FPM pool.
diff --git a/nixos/modules/services/web-apps/privatebin.nix b/nixos/modules/services/web-apps/privatebin.nix
index 5fff838b26dd..7633ef8c03ce 100644
--- a/nixos/modules/services/web-apps/privatebin.nix
+++ b/nixos/modules/services/web-apps/privatebin.nix
@@ -108,7 +108,6 @@ in
           "pm.max_requests" = 500;
         }
       '';
-      default = { };
       description = ''
         Options for the PrivateBin PHP pool. See the documentation on <literal>php-fpm.conf</literal>
         for details on configuration directives.
diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
index 2fbbe34fddbf..4356bfe20f4b 100644
--- a/nixos/modules/services/web-apps/wordpress.nix
+++ b/nixos/modules/services/web-apps/wordpress.nix
@@ -412,7 +412,6 @@ in
 
       sites = mkOption {
         type = types.attrsOf (types.submodule siteOpts);
-        default = { };
         description = "Specification of one or more WordPress sites to serve";
       };
 
diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
index fb5ed8f789fd..16a654ffc18f 100644
--- a/nixos/modules/services/web-servers/caddy/default.nix
+++ b/nixos/modules/services/web-servers/caddy/default.nix
@@ -258,7 +258,6 @@ in
 
     virtualHosts = mkOption {
       type = with types; attrsOf (submodule (import ./vhost-options.nix { inherit cfg; }));
-      default = { };
       example = literalExpression ''
         {
           "hydra.example.com" = {
diff --git a/nixos/modules/services/web-servers/fcgiwrap.nix b/nixos/modules/services/web-servers/fcgiwrap.nix
index b99adb20796e..ce3c525672d8 100644
--- a/nixos/modules/services/web-servers/fcgiwrap.nix
+++ b/nixos/modules/services/web-servers/fcgiwrap.nix
@@ -38,7 +38,6 @@ in
 
   options.services.fcgiwrap.instances = mkOption {
     description = "Configuration for fcgiwrap instances.";
-    default = { };
     type = types.attrsOf (
       types.submodule (
         { config, ... }:
diff --git a/nixos/modules/services/web-servers/h2o/vhost-options.nix b/nixos/modules/services/web-servers/h2o/vhost-options.nix
index 4869dccc30a4..eaa7696552f3 100644
--- a/nixos/modules/services/web-servers/h2o/vhost-options.nix
+++ b/nixos/modules/services/web-servers/h2o/vhost-options.nix
@@ -236,7 +236,6 @@ in
 
     settings = mkOption {
       type = types.attrs;
-      default = { };
       description = ''
         Attrset to be transformed into YAML for host config. Note that the HTTP
         / TLS configurations will override these config values. See
diff --git a/nixos/modules/services/web-servers/merecat.nix b/nixos/modules/services/web-servers/merecat.nix
index 5591407f5590..104df001dfcf 100644
--- a/nixos/modules/services/web-servers/merecat.nix
+++ b/nixos/modules/services/web-servers/merecat.nix
@@ -28,7 +28,6 @@ in
 
     settings = mkOption {
       inherit (format) type;
-      default = { };
       description = ''
         Merecat configuration. Refer to {manpage}`merecat(8)` for details on supported values.
       '';
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index e151149c24bd..5a75f1e76458 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -1124,7 +1124,6 @@ in
             }
           )
         );
-        default = { };
         description = ''
           Configure a proxy cache path entry.
           See <https://nginx.org/en/docs/http/ngx_http_proxy_module.html#proxy_cache_path> for documentation.
diff --git a/nixos/modules/services/web-servers/nginx/location-options.nix b/nixos/modules/services/web-servers/nginx/location-options.nix
index 262139470e9a..5bb62d3aa610 100644
--- a/nixos/modules/services/web-servers/nginx/location-options.nix
+++ b/nixos/modules/services/web-servers/nginx/location-options.nix
@@ -110,7 +110,6 @@ with lib;
 
     fastcgiParams = mkOption {
       type = types.attrsOf (types.either types.str types.path);
-      default = { };
       description = ''
         FastCGI parameters to override.  Unlike in the Nginx
         configuration file, overriding only some default parameters
diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index 14546422430c..23fe5d5c1c09 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -326,7 +326,6 @@ with lib;
 
     basicAuth = mkOption {
       type = types.attrsOf types.str;
-      default = { };
       example = literalExpression ''
         {
           user = "password";
@@ -357,7 +356,6 @@ with lib;
           }
         )
       );
-      default = { };
       example = literalExpression ''
         {
           "/" = {
diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
index bb3d60e6633f..6a562f98132d 100644
--- a/nixos/modules/services/web-servers/phpfpm/default.nix
+++ b/nixos/modules/services/web-servers/phpfpm/default.nix
@@ -184,7 +184,6 @@ in
             int
             bool
           ]);
-        default = { };
         description = ''
           PHP-FPM global directives. Refer to the "List of global php-fpm.conf directives" section of
           <https://www.php.net/manual/en/install.fpm.configuration.php>
diff --git a/nixos/modules/system/boot/clevis.nix b/nixos/modules/system/boot/clevis.nix
index 9ac8496297f2..e67940265791 100644
--- a/nixos/modules/system/boot/clevis.nix
+++ b/nixos/modules/system/boot/clevis.nix
@@ -26,7 +26,6 @@ in
 
     boot.initrd.clevis.devices = lib.mkOption {
       description = "Encrypted devices that need to be unlocked at boot using Clevis";
-      default = { };
       type = lib.types.attrsOf (
         lib.types.submodule {
           options.secretFile = lib.mkOption {
diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index d2877ff29691..6824656b2412 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -202,7 +202,6 @@ in
 
     boot.kernelModules = mkOption {
       type = attrNamesToTrue;
-      default = { };
       description = ''
         The set of kernel modules to be loaded in the second stage of
         the boot process.  Note that modules that are needed to
@@ -217,7 +216,6 @@ in
 
     boot.initrd.availableKernelModules = mkOption {
       type = attrNamesToTrue;
-      default = { };
       example = [
         "sata_nv"
         "ext3"
@@ -244,7 +242,6 @@ in
 
     boot.initrd.kernelModules = mkOption {
       type = attrNamesToTrue;
-      default = { };
       description = ''
         Set of modules that are always loaded by the initrd.
 
diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
index 775aedeb2755..99ea7db54525 100644
--- a/nixos/modules/system/boot/loader/grub/grub.nix
+++ b/nixos/modules/system/boot/loader/grub/grub.nix
@@ -208,7 +208,6 @@ in
       };
 
       users = mkOption {
-        default = { };
         example = {
           root = {
             hashedPasswordFile = "/path/to/file";
@@ -467,7 +466,6 @@ in
 
       extraFiles = mkOption {
         type = types.attrsOf types.path;
-        default = { };
         example = literalExpression ''
           { "memtest.bin" = pkgs.memtest86plus.efi; }
         '';
diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
index a848ceb2cd9b..5fc56feed5d2 100644
--- a/nixos/modules/system/boot/loader/limine/limine.nix
+++ b/nixos/modules/system/boot/loader/limine/limine.nix
@@ -120,7 +120,6 @@ in
     };
 
     additionalFiles = lib.mkOption {
-      default = { };
       type = lib.types.attrsOf lib.types.path;
       example = lib.literalExpression ''
         { "efi/memtest86/memtest86.efi" = "''${pkgs.memtest86-efi}/BOOTX64.efi"; }
diff --git a/nixos/modules/system/boot/loader/refind/refind.nix b/nixos/modules/system/boot/loader/refind/refind.nix
index 8e52edd1610f..0af3bd612571 100644
--- a/nixos/modules/system/boot/loader/refind/refind.nix
+++ b/nixos/modules/system/boot/loader/refind/refind.nix
@@ -62,7 +62,6 @@ in
         '';
       };
       additionalFiles = mkOption {
-        default = { };
         type = types.attrsOf types.path;
         example = literalExpression ''
           { "efi/memtest86/memtest86.efi" = "''${pkgs.memtest86-efi}/BOOTX64.efi"; }
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 28ba374272f3..6ad1edd5b0f2 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -390,7 +390,6 @@ in
 
     extraFiles = mkOption {
       type = types.attrsOf types.path;
-      default = { };
       example = literalExpression ''
         { "efi/memtest86/memtest.efi" = pkgs.memtest86plus.efi; }
       '';
@@ -435,7 +434,6 @@ in
     };
 
     windows = mkOption {
-      default = { };
       description = ''
         Make Windows bootable from systemd-boot. This option is not necessary when Windows and
         NixOS use the same EFI System Partition (ESP). In that case, Windows will automatically be
diff --git a/nixos/modules/system/boot/modprobe.nix b/nixos/modules/system/boot/modprobe.nix
index 18c34f547c85..cc8a3042a824 100644
--- a/nixos/modules/system/boot/modprobe.nix
+++ b/nixos/modules/system/boot/modprobe.nix
@@ -36,7 +36,6 @@ in
 
     boot.blacklistedKernelModules = mkOption {
       type = attrNamesToTrue;
-      default = { };
       example = [
         "cirrusfb"
         "i2c_piix4"
diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 978b6d9f8c88..60560cd09d60 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -1928,7 +1928,6 @@ let
     };
 
     dhcpV4Config = mkOption {
-      default = { };
       example = {
         DUIDType = "vendor";
       };
@@ -1941,7 +1940,6 @@ let
     };
 
     dhcpV6Config = mkOption {
-      default = { };
       example = {
         DUIDType = "vendor";
       };
@@ -2014,7 +2012,6 @@ let
     };
 
     bridgeConfig = mkOption {
-      default = { };
       example = {
         STP = true;
       };
@@ -2027,7 +2024,6 @@ let
     };
 
     vlanConfig = mkOption {
-      default = { };
       example = {
         Id = 4;
       };
@@ -2040,7 +2036,6 @@ let
     };
 
     ipvlanConfig = mkOption {
-      default = { };
       example = {
         Mode = "L2";
         Flags = "private";
@@ -2053,7 +2048,6 @@ let
     };
 
     ipvtapConfig = mkOption {
-      default = { };
       example = {
         Mode = "L3";
         Flags = "vepa";
@@ -2066,7 +2060,6 @@ let
     };
 
     macvlanConfig = mkOption {
-      default = { };
       example = {
         Mode = "private";
       };
@@ -2079,7 +2072,6 @@ let
     };
 
     vxlanConfig = mkOption {
-      default = { };
       type = types.addCheck (types.attrsOf unitOption) check.netdev.sectionVXLAN;
       description = ''
         Each attribute in this set specifies an option in the
@@ -2102,7 +2094,6 @@ let
     };
 
     fooOverUDPConfig = mkOption {
-      default = { };
       example = {
         Port = 9001;
       };
@@ -2115,7 +2106,6 @@ let
     };
 
     peerConfig = mkOption {
-      default = { };
       example = {
         Name = "veth2";
       };
@@ -2128,7 +2118,6 @@ let
     };
 
     tunConfig = mkOption {
-      default = { };
       example = {
         User = "openvpn";
       };
@@ -2141,7 +2130,6 @@ let
     };
 
     tapConfig = mkOption {
-      default = { };
       example = {
         User = "openvpn";
       };
@@ -2154,7 +2142,6 @@ let
     };
 
     l2tpConfig = mkOption {
-      default = { };
       example = {
         TunnelId = 10;
         PeerTunnelId = 12;
@@ -2227,7 +2214,6 @@ let
     };
 
     bondConfig = mkOption {
-      default = { };
       example = {
         Mode = "802.3ad";
       };
@@ -2240,7 +2226,6 @@ let
     };
 
     xfrmConfig = mkOption {
-      default = { };
       example = {
         InterfaceId = 1;
       };
@@ -2253,7 +2238,6 @@ let
     };
 
     vrfConfig = mkOption {
-      default = { };
       example = {
         Table = 2342;
       };
@@ -2268,7 +2252,6 @@ let
     };
 
     wlanConfig = mkOption {
-      default = { };
       example = {
         PhysicalDevice = 0;
         Type = "station";
@@ -2281,7 +2264,6 @@ let
     };
 
     batmanAdvancedConfig = mkOption {
-      default = { };
       example = {
         GatewayMode = "server";
         RoutingAlgorithm = "batman-v";
@@ -2312,7 +2294,6 @@ let
     };
 
     networkConfig = mkOption {
-      default = { };
       example = {
         Description = "My Network";
       };
@@ -2419,7 +2400,6 @@ let
     };
 
     ipv6SendRAConfig = mkOption {
-      default = { };
       example = {
         EmitDNS = true;
         Managed = true;
@@ -2490,7 +2470,6 @@ let
     };
 
     bridgeConfig = mkOption {
-      default = { };
       example = {
         MulticastFlood = false;
         Cost = 20;
@@ -2547,7 +2526,6 @@ let
     };
 
     canConfig = mkOption {
-      default = { };
       example = { };
       type = types.addCheck (types.attrsOf unitOption) check.network.sectionCAN;
       description = ''
@@ -2558,7 +2536,6 @@ let
     };
 
     ipoIBConfig = mkOption {
-      default = { };
       example = { };
       type = types.addCheck (types.attrsOf unitOption) check.network.sectionIPoIB;
       description = ''
@@ -2569,7 +2546,6 @@ let
     };
 
     qdiscConfig = mkOption {
-      default = { };
       example = {
         Parent = "ingress";
       };
@@ -2582,7 +2558,6 @@ let
     };
 
     networkEmulatorConfig = mkOption {
-      default = { };
       example = {
         Parent = "ingress";
         DelaySec = "20msec";
@@ -2721,7 +2696,6 @@ let
     };
 
     cakeConfig = mkOption {
-      default = { };
       example = {
         Bandwidth = "40M";
         OverheadBytes = 8;
@@ -2736,7 +2710,6 @@ let
     };
 
     controlledDelayConfig = mkOption {
-      default = { };
       example = {
         Parent = "ingress";
         TargetSec = "20msec";
@@ -2763,7 +2736,6 @@ let
     };
 
     deficitRoundRobinSchedulerClassConfig = mkOption {
-      default = { };
       example = {
         Parent = "root";
         QuantumBytes = "300k";
@@ -2808,7 +2780,6 @@ let
     };
 
     fairQueueingControlledDelayConfig = mkOption {
-      default = { };
       example = {
         Parent = "root";
         Flows = 5;
@@ -2863,7 +2834,6 @@ let
     };
 
     hierarchyTokenBucketClassConfig = mkOption {
-      default = { };
       example = {
         Parent = "root";
         Rate = "10M";
@@ -2904,7 +2874,6 @@ let
     };
 
     quickFairQueueingConfigClass = mkOption {
-      default = { };
       example = {
         Parent = "root";
         Weight = 133;
@@ -3189,21 +3158,18 @@ let
     };
 
     links = mkOption {
-      default = { };
       inherit visible;
       type = with types; attrsOf (submodule [ { options = linkOptions; } ]);
       description = "Definition of systemd network links.";
     };
 
     netdevs = mkOption {
-      default = { };
       inherit visible;
       type = with types; attrsOf (submodule [ { options = netdevOptions; } ]);
       description = "Definition of systemd network devices.";
     };
 
     networks = mkOption {
-      default = { };
       inherit visible;
       type =
         with types;
@@ -3228,7 +3194,6 @@ let
 
     units = mkOption {
       description = "Definition of networkd units.";
-      default = { };
       internal = true;
       type =
         with types;
diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index 25569afdf78b..89417e1ac417 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -139,7 +139,6 @@ in
           dns-delegate files to be created.
           See {manpage}`systemd.dns-delegate(5)` for more info.
         '';
-        default = { };
         type = types.attrsOf (
           types.submodule {
             options.Delegate = mkOption {
diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 4d1a4036db21..e6072fb47e2c 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -646,7 +646,6 @@ in
     };
 
     boot.initrd.secrets = mkOption {
-      default = { };
       type = types.attrsOf (types.nullOr types.path);
       description = ''
         Secrets to append to the initrd. The attribute name is the
@@ -667,7 +666,6 @@ in
     };
 
     boot.initrd.supportedFilesystems = mkOption {
-      default = { };
       inherit (options.boot.supportedFilesystems) example type description;
     };
 
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 6f27ea88a58e..b704dc228ee1 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -286,7 +286,6 @@ in
     };
 
     targets = mkOption {
-      default = { };
       type = systemdUtils.types.targets;
       description = "Definition of systemd target units; see {manpage}`systemd.target(5)`";
     };
@@ -343,7 +342,6 @@ in
 
     generators = mkOption {
       type = types.attrsOf types.path;
-      default = { };
       example = {
         systemd-gpt-auto-generator = "/dev/null";
       };
@@ -378,7 +376,6 @@ in
 
     shutdown = mkOption {
       type = types.attrsOf types.path;
-      default = { };
       description = ''
         Definition of systemd shutdown executables.
         For each `NAME = VALUE` pair of the attrSet, a link is generated from
@@ -433,7 +430,6 @@ in
             package
           ])
         );
-      default = { };
       example = {
         SYSTEMD_LOG_LEVEL = "debug";
       };
diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index 7eb26ae6e878..24749aa4f577 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -203,7 +203,6 @@ in
             package
           ])
         );
-      default = { };
       defaultText = ''
         {
           PATH = "/bin:/sbin";
@@ -246,7 +245,6 @@ in
         }
       '';
       type = types.attrsOf types.path;
-      default = { };
     };
 
     suppressedStorePaths = mkOption {
@@ -343,7 +341,6 @@ in
 
     units = mkOption {
       description = "Definition of systemd units.";
-      default = { };
       visible = "shallow";
       type = systemdUtils.types.units;
     };
@@ -356,35 +353,30 @@ in
     };
 
     targets = mkOption {
-      default = { };
       visible = "shallow";
       type = systemdUtils.types.initrdTargets;
       description = "Definition of systemd target units.";
     };
 
     services = mkOption {
-      default = { };
       type = systemdUtils.types.initrdServices;
       visible = "shallow";
       description = "Definition of systemd service units.";
     };
 
     sockets = mkOption {
-      default = { };
       type = systemdUtils.types.initrdSockets;
       visible = "shallow";
       description = "Definition of systemd socket units.";
     };
 
     timers = mkOption {
-      default = { };
       type = systemdUtils.types.initrdTimers;
       visible = "shallow";
       description = "Definition of systemd timer units.";
     };
 
     paths = mkOption {
-      default = { };
       type = systemdUtils.types.initrdPaths;
       visible = "shallow";
       description = "Definition of systemd path units.";
diff --git a/nixos/modules/system/boot/systemd/nspawn.nix b/nixos/modules/system/boot/systemd/nspawn.nix
index b57499a6b8e7..d0c430c31dcc 100644
--- a/nixos/modules/system/boot/systemd/nspawn.nix
+++ b/nixos/modules/system/boot/systemd/nspawn.nix
@@ -118,7 +118,6 @@ let
       };
 
       filesConfig = mkOption {
-        default = { };
         example = {
           Bind = [ "/home/alice" ];
         };
@@ -131,7 +130,6 @@ let
       };
 
       networkConfig = mkOption {
-        default = { };
         example = {
           Private = false;
         };
diff --git a/nixos/modules/system/boot/systemd/user.nix b/nixos/modules/system/boot/systemd/user.nix
index d71de1c747b6..5ddb2d59574a 100644
--- a/nixos/modules/system/boot/systemd/user.nix
+++ b/nixos/modules/system/boot/systemd/user.nix
@@ -80,12 +80,10 @@ in
 
     systemd.user.units = mkOption {
       description = "Definition of systemd per-user units.";
-      default = { };
       type = systemdUtils.types.units;
     };
 
     systemd.user.paths = mkOption {
-      default = { };
       type = systemdUtils.types.paths;
       description = "Definition of systemd per-user path units.";
     };
@@ -144,7 +142,6 @@ in
           Per-user rules for creation, deletion and cleaning of volatile and
           temporary files automatically.
         '';
-        default = { };
         type = types.attrsOf (
           types.submodule {
             options = {
diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
index 65d3a5192c45..59f63032dfa3 100644
--- a/nixos/modules/system/etc/etc.nix
+++ b/nixos/modules/system/etc/etc.nix
@@ -104,7 +104,6 @@ in
     };
 
     environment.etc = lib.mkOption {
-      default = { };
       example = lib.literalExpression ''
         { example-configuration-file =
             { source = "/nix/store/.../etc/dir/file.conf.example";
diff --git a/nixos/modules/system/service/systemd/service.nix b/nixos/modules/system/service/systemd/service.nix
index 5fdf70c53b08..d69c2bef89f1 100644
--- a/nixos/modules/system/service/systemd/service.nix
+++ b/nixos/modules/system/service/systemd/service.nix
@@ -130,7 +130,6 @@ in
           ];
         }
       );
-      default = { };
     };
     systemd.sockets = mkOption {
       description = ''
@@ -139,7 +138,6 @@ in
         See {option}`systemd.services`.
       '';
       type = types.lazyAttrsOf types.deferredModule;
-      default = { };
     };
 
     # Also import systemd logic into sub-services
diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index 5753e4a5231c..0670d5f8afaa 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -375,7 +375,6 @@ in
     };
 
     boot.supportedFilesystems = mkOption {
-      default = { };
       example = literalExpression ''
         {
           btrfs = true;
@@ -392,7 +391,6 @@ in
     };
 
     boot.specialFileSystems = mkOption {
-      default = { };
       type = types.attrsOf (types.submodule coreFileSystemOpts);
       apply = lib.filterAttrs (_: fs: fs.enable);
       internal = true;
diff --git a/nixos/modules/tasks/filesystems/nfs.nix b/nixos/modules/tasks/filesystems/nfs.nix
index d6a3fe29e0b4..3bafd7ebb829 100644
--- a/nixos/modules/tasks/filesystems/nfs.nix
+++ b/nixos/modules/tasks/filesystems/nfs.nix
@@ -90,7 +90,6 @@ in
       };
       settings = lib.mkOption {
         type = format.type;
-        default = { };
         description = ''
           General configuration for NFS daemons and tools.
           See {manpage}`nfs.conf(5)` and related man pages for details.
diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 66e7975be188..884dedc53eb9 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -426,7 +426,6 @@ in
             };
           }
         );
-        default = { };
         description = ''
           Configuration for individual pools to override global defaults.
         '';
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index a1a4214ed6e5..6bc9a95868e8 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -860,7 +860,6 @@ in
     };
 
     networking.bridges = mkOption {
-      default = { };
       example = {
         br0.interfaces = [
           "eth0"
@@ -951,7 +950,6 @@ in
 
               driverOptions = mkOption {
                 type = types.attrsOf types.str;
-                default = { };
                 example = literalExpression driverOptionsExample;
                 description = ''
                   Options for the bonding driver.
@@ -1012,7 +1010,6 @@ in
       };
 
     networking.macvlans = mkOption {
-      default = { };
       example = literalExpression ''
         {
           wan = {
@@ -1171,7 +1168,6 @@ in
     };
 
     networking.ipips = mkOption {
-      default = { };
       example = literalExpression ''
         {
           wan4in6 = {
@@ -1268,7 +1264,6 @@ in
     };
 
     networking.sits = mkOption {
-      default = { };
       example = literalExpression ''
         {
           hurricane = {
@@ -1494,7 +1489,6 @@ in
     };
 
     networking.vlans = mkOption {
-      default = { };
       example = literalExpression ''
         {
           vlan0 = {
@@ -1539,7 +1533,6 @@ in
     };
 
     networking.wlanInterfaces = mkOption {
-      default = { };
       example = literalExpression ''
         {
           wlan-station0 = {
diff --git a/nixos/modules/virtualisation/amazon-options.nix b/nixos/modules/virtualisation/amazon-options.nix
index b08ba72dc172..d94b95e75219 100644
--- a/nixos/modules/virtualisation/amazon-options.nix
+++ b/nixos/modules/virtualisation/amazon-options.nix
@@ -28,8 +28,6 @@ in
             on an existing system.
           '';
 
-          default = { };
-
           type = types.attrsOf (
             types.submodule {
               options = {
@@ -41,7 +39,6 @@ in
                 properties = lib.mkOption {
                   description = "Properties to set on this dataset.";
                   type = types.attrsOf types.str;
-                  default = { };
                 };
               };
             }
diff --git a/nixos/modules/virtualisation/containerd.nix b/nixos/modules/virtualisation/containerd.nix
index 1ba7117aa245..683d8016ca9d 100644
--- a/nixos/modules/virtualisation/containerd.nix
+++ b/nixos/modules/virtualisation/containerd.nix
@@ -48,7 +48,6 @@ in
     };
 
     args = lib.mkOption {
-      default = { };
       description = "extra args to append to the containerd cmdline";
       type = attrsOf str;
     };
diff --git a/nixos/modules/virtualisation/guest-networking-options.nix b/nixos/modules/virtualisation/guest-networking-options.nix
index 39d9eea24f3d..8efbc54e1365 100644
--- a/nixos/modules/virtualisation/guest-networking-options.nix
+++ b/nixos/modules/virtualisation/guest-networking-options.nix
@@ -86,7 +86,6 @@ in
     };
 
     virtualisation.interfaces = lib.mkOption {
-      default = { };
       example = {
         enp1s0.vlan = 1;
       };
diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index 0825a141ec9a..3294425d0ba7 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -122,7 +122,6 @@ let
     options = {
       daemon = mkOption {
         type = types.attrsOf types.path;
-        default = { };
         description = ''
           Hooks that will be placed under /var/lib/libvirt/hooks/daemon.d/
           and called for daemon start/shutdown/SIGHUP events.
diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index 93d40242de61..66242bc2d926 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -650,7 +650,6 @@ in
 
               specialArgs = mkOption {
                 type = types.attrsOf types.unspecified;
-                default = { };
                 description = ''
                   A set of special arguments to be passed to NixOS modules.
                   This will be merged into the `specialArgs` used to evaluate
@@ -773,7 +772,6 @@ in
                   attrsOf (submodule {
                     options = networkOptions;
                   });
-                default = { };
                 description = ''
                   Extra veth-pairs to be created for the container.
                 '';
diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
index a21c39470a71..e41388a00cc6 100644
--- a/nixos/modules/virtualisation/oci-containers.nix
+++ b/nixos/modules/virtualisation/oci-containers.nix
@@ -100,7 +100,6 @@ let
 
         labels = mkOption {
           type = with types; attrsOf str;
-          default = { };
           description = "Labels to attach to the container at runtime.";
           example = {
             "traefik.https.routers.example.rule" = "Host(`example.container`)";
@@ -567,7 +566,6 @@ in
     };
 
     containers = mkOption {
-      default = { };
       type = types.attrsOf (types.submodule containerOptions);
       description = "OCI (Docker) containers to run as systemd services.";
     };
diff --git a/nixos/modules/virtualisation/openstack-options.nix b/nixos/modules/virtualisation/openstack-options.nix
index 25e4f3568f89..ed097c36dfd4 100644
--- a/nixos/modules/virtualisation/openstack-options.nix
+++ b/nixos/modules/virtualisation/openstack-options.nix
@@ -28,8 +28,6 @@ in
             on an existing system.
           '';
 
-          default = { };
-
           type = types.attrsOf (
             types.submodule {
               options = {
@@ -41,7 +39,6 @@ in
                 properties = lib.mkOption {
                   description = "Properties to set on this dataset.";
                   type = types.attrsOf types.str;
-                  default = { };
                 };
               };
             }
diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
index a1582e404c9f..1eecf5354599 100644
--- a/nixos/modules/virtualisation/proxmox-image.nix
+++ b/nixos/modules/virtualisation/proxmox-image.nix
@@ -144,7 +144,6 @@ with lib;
           str
           int
         ]);
-      default = { };
       example = literalExpression ''
         {
           cpu = "host";
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index ce96585aedcd..29d608fef5b4 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -562,7 +562,6 @@ in
           };
         }
       );
-      default = { };
       example = {
         my-share = {
           source = "/path/to/be/shared";
diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 46a0dfcfcfe9..2ce9d530d65e 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -314,12 +314,10 @@ optionalAttrs allowAliases aliases
               options = {
                 sections = mkOption rec {
                   type = attrsOf (iniSection atom);
-                  default = { };
                   description = type.description;
                 };
                 globalSection = mkOption rec {
                   type = iniSection atom;
-                  default = { };
                   description = "global " + type.description;
                 };
               };
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index ed7502df6fee..08451b7b6cd0 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -124,7 +124,6 @@ let
 
         To set the configuration file for individual calls, use `fetchgit { gitConfigFile = "..."; }`.
       '';
-      default = { };
       example = {
         url."https://my-github-mirror.local".insteadOf = [ "https://github.com" ];
       };
