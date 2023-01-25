From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/25] nixos/manual: render module chapters with nixos-render-docs
Date: Wed, 25 Jan 2023 23:46:02 +0000
Message-ID: <212684.patch.0a6e6cf7e698@nixpkgs.nixlore.dev>
In-Reply-To: <212684@nixpkgs.nixlore.dev>
References: <212684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212684/commits/0a6e6cf7e698a6a08a62d8863e2c66b36d5db0d9
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this converts meta.doc into an md pointer, not an xml pointer. since we
no longer need xml for manual chapters we can also remove support for
manual chapters from md-to-db.sh

since pandoc converts smart quotes to docbook quote elements and our
nixos-render-docs does not we lose this distinction in the rendered
output. that's probably not that bad, our stylesheet didn't make use of
this anyway (and pre-23.05 versions of the chapters didn't use quote
elements either).

also updates the nixpkgs manual to clarify that option docs support all
extensions (although it doesn't support headings at all, so heading
anchors don't work by extension).
---
 .../contributing-to-documentation.chapter.md  |  14 +-
 nixos/doc/manual/default.nix                  |  15 +-
 .../development/meta-attributes.section.md    |  26 +-
 .../development/meta-attributes.section.xml   |  29 +-
 nixos/doc/manual/md-to-db.sh                  |  18 -
 nixos/modules/i18n/input-method/default.nix   |   2 +-
 nixos/modules/i18n/input-method/default.xml   | 275 ----------
 nixos/modules/misc/meta.nix                   |   2 +-
 .../programs/digitalbitbox/default.nix        |   2 +-
 .../programs/digitalbitbox/default.xml        |  70 ---
 nixos/modules/programs/plotinus.nix           |   2 +-
 nixos/modules/programs/plotinus.xml           |  30 --
 nixos/modules/programs/zsh/oh-my-zsh.nix      |   2 +-
 nixos/modules/programs/zsh/oh-my-zsh.xml      | 154 ------
 nixos/modules/security/acme/default.nix       |   2 +-
 nixos/modules/security/acme/default.xml       | 395 --------------
 nixos/modules/services/backup/borgbackup.nix  |   2 +-
 nixos/modules/services/backup/borgbackup.xml  | 215 --------
 .../services/databases/foundationdb.nix       |   2 +-
 .../services/databases/foundationdb.xml       | 425 ---------------
 .../modules/services/databases/postgresql.nix |   2 +-
 .../modules/services/databases/postgresql.xml | 250 ---------
 nixos/modules/services/desktops/flatpak.nix   |   2 +-
 nixos/modules/services/desktops/flatpak.xml   |  59 ---
 .../services/development/blackfire.nix        |   2 +-
 .../services/development/blackfire.xml        |  61 ---
 nixos/modules/services/editors/emacs.nix      |   2 +-
 nixos/modules/services/editors/emacs.xml      | 490 ------------------
 nixos/modules/services/hardware/trezord.nix   |   2 +-
 nixos/modules/services/hardware/trezord.xml   |  29 --
 nixos/modules/services/mail/mailman.nix       |   2 +-
 nixos/modules/services/mail/mailman.xml       | 112 ----
 nixos/modules/services/matrix/mjolnir.nix     |   2 +-
 nixos/modules/services/matrix/mjolnir.xml     | 148 ------
 nixos/modules/services/matrix/synapse.nix     |   2 +-
 nixos/modules/services/matrix/synapse.xml     | 263 ----------
 nixos/modules/services/misc/gitlab.nix        |   2 +-
 nixos/modules/services/misc/gitlab.xml        | 143 -----
 .../services/misc/sourcehut/default.nix       |   2 +-
 .../services/misc/sourcehut/default.xml       | 113 ----
 .../services/misc/taskserver/default.nix      |   2 +-
 .../services/misc/taskserver/default.xml      | 130 -----
 nixos/modules/services/misc/weechat.nix       |   2 +-
 nixos/modules/services/misc/weechat.xml       |  63 ---
 .../services/monitoring/parsedmarc.nix        |   2 +-
 .../services/monitoring/parsedmarc.xml        | 126 -----
 .../monitoring/prometheus/exporters.nix       |   2 +-
 .../monitoring/prometheus/exporters.xml       | 245 ---------
 .../litestream/default.nix                    |   2 +-
 .../litestream/default.xml                    |  62 ---
 .../networking/firefox-syncserver.nix         |   2 +-
 .../networking/firefox-syncserver.xml         |  79 ---
 .../modules/services/networking/mosquitto.nix |   2 +-
 .../modules/services/networking/mosquitto.xml | 149 ------
 nixos/modules/services/networking/pleroma.nix |   2 +-
 nixos/modules/services/networking/pleroma.xml | 244 ---------
 nixos/modules/services/networking/prosody.nix |   2 +-
 nixos/modules/services/networking/prosody.xml |  92 ----
 .../modules/services/networking/yggdrasil.nix |   2 +-
 .../modules/services/networking/yggdrasil.xml | 157 ------
 nixos/modules/services/search/meilisearch.nix |   2 +-
 nixos/modules/services/search/meilisearch.xml |  87 ----
 nixos/modules/services/web-apps/akkoma.nix    |   2 +-
 nixos/modules/services/web-apps/akkoma.xml    | 398 --------------
 nixos/modules/services/web-apps/discourse.nix |   2 +-
 nixos/modules/services/web-apps/discourse.xml | 331 ------------
 nixos/modules/services/web-apps/grocy.nix     |   2 +-
 nixos/modules/services/web-apps/grocy.xml     |  84 ---
 .../modules/services/web-apps/jitsi-meet.nix  |   2 +-
 .../modules/services/web-apps/jitsi-meet.xml  |  55 --
 nixos/modules/services/web-apps/keycloak.nix  |   2 +-
 nixos/modules/services/web-apps/keycloak.xml  | 177 -------
 nixos/modules/services/web-apps/lemmy.nix     |   2 +-
 nixos/modules/services/web-apps/lemmy.xml     |  53 --
 nixos/modules/services/web-apps/matomo.nix    |   2 +-
 nixos/modules/services/web-apps/matomo.xml    | 107 ----
 nixos/modules/services/web-apps/nextcloud.nix |   2 +-
 nixos/modules/services/web-apps/nextcloud.xml | 333 ------------
 nixos/modules/services/web-apps/pict-rs.nix   |   2 +-
 nixos/modules/services/web-apps/pict-rs.xml   | 185 -------
 nixos/modules/services/web-apps/plausible.nix |   2 +-
 nixos/modules/services/web-apps/plausible.xml |  45 --
 nixos/modules/services/web-servers/garage.nix |   2 +-
 nixos/modules/services/web-servers/garage.xml | 206 --------
 .../services/x11/desktop-managers/gnome.nix   |   2 +-
 .../services/x11/desktop-managers/gnome.xml   | 261 ----------
 .../x11/desktop-managers/pantheon.nix         |   2 +-
 .../x11/desktop-managers/pantheon.xml         | 171 ------
 .../system/boot/loader/external/external.nix  |   2 +-
 .../system/boot/loader/external/external.xml  |  43 --
 90 files changed, 66 insertions(+), 7237 deletions(-)
 delete mode 100644 nixos/modules/i18n/input-method/default.xml
 delete mode 100644 nixos/modules/programs/digitalbitbox/default.xml
 delete mode 100644 nixos/modules/programs/plotinus.xml
 delete mode 100644 nixos/modules/programs/zsh/oh-my-zsh.xml
 delete mode 100644 nixos/modules/security/acme/default.xml
 delete mode 100644 nixos/modules/services/backup/borgbackup.xml
 delete mode 100644 nixos/modules/services/databases/foundationdb.xml
 delete mode 100644 nixos/modules/services/databases/postgresql.xml
 delete mode 100644 nixos/modules/services/desktops/flatpak.xml
 delete mode 100644 nixos/modules/services/development/blackfire.xml
 delete mode 100644 nixos/modules/services/editors/emacs.xml
 delete mode 100644 nixos/modules/services/hardware/trezord.xml
 delete mode 100644 nixos/modules/services/mail/mailman.xml
 delete mode 100644 nixos/modules/services/matrix/mjolnir.xml
 delete mode 100644 nixos/modules/services/matrix/synapse.xml
 delete mode 100644 nixos/modules/services/misc/gitlab.xml
 delete mode 100644 nixos/modules/services/misc/sourcehut/default.xml
 delete mode 100644 nixos/modules/services/misc/taskserver/default.xml
 delete mode 100644 nixos/modules/services/misc/weechat.xml
 delete mode 100644 nixos/modules/services/monitoring/parsedmarc.xml
 delete mode 100644 nixos/modules/services/monitoring/prometheus/exporters.xml
 delete mode 100644 nixos/modules/services/network-filesystems/litestream/default.xml
 delete mode 100644 nixos/modules/services/networking/firefox-syncserver.xml
 delete mode 100644 nixos/modules/services/networking/mosquitto.xml
 delete mode 100644 nixos/modules/services/networking/pleroma.xml
 delete mode 100644 nixos/modules/services/networking/prosody.xml
 delete mode 100644 nixos/modules/services/networking/yggdrasil.xml
 delete mode 100644 nixos/modules/services/search/meilisearch.xml
 delete mode 100644 nixos/modules/services/web-apps/akkoma.xml
 delete mode 100644 nixos/modules/services/web-apps/discourse.xml
 delete mode 100644 nixos/modules/services/web-apps/grocy.xml
 delete mode 100644 nixos/modules/services/web-apps/jitsi-meet.xml
 delete mode 100644 nixos/modules/services/web-apps/keycloak.xml
 delete mode 100644 nixos/modules/services/web-apps/lemmy.xml
 delete mode 100644 nixos/modules/services/web-apps/matomo.xml
 delete mode 100644 nixos/modules/services/web-apps/nextcloud.xml
 delete mode 100644 nixos/modules/services/web-apps/pict-rs.xml
 delete mode 100644 nixos/modules/services/web-apps/plausible.xml
 delete mode 100644 nixos/modules/services/web-servers/garage.xml
 delete mode 100644 nixos/modules/services/x11/desktop-managers/gnome.xml
 delete mode 100644 nixos/modules/services/x11/desktop-managers/pantheon.xml
 delete mode 100644 nixos/modules/system/boot/loader/external/external.xml

[nixlore: this patch is 325294 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/contributing/contributing-to-documentation.chapter.md b/doc/contributing/contributing-to-documentation.chapter.md
diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
diff --git a/nixos/doc/manual/development/meta-attributes.section.md b/nixos/doc/manual/development/meta-attributes.section.md
diff --git a/nixos/doc/manual/from_md/development/meta-attributes.section.xml b/nixos/doc/manual/from_md/development/meta-attributes.section.xml
diff --git a/nixos/doc/manual/md-to-db.sh b/nixos/doc/manual/md-to-db.sh
diff --git a/nixos/modules/i18n/input-method/default.nix b/nixos/modules/i18n/input-method/default.nix
diff --git a/nixos/modules/i18n/input-method/default.xml b/nixos/modules/i18n/input-method/default.xml
diff --git a/nixos/modules/misc/meta.nix b/nixos/modules/misc/meta.nix
diff --git a/nixos/modules/programs/digitalbitbox/default.nix b/nixos/modules/programs/digitalbitbox/default.nix
diff --git a/nixos/modules/programs/digitalbitbox/default.xml b/nixos/modules/programs/digitalbitbox/default.xml
diff --git a/nixos/modules/programs/plotinus.nix b/nixos/modules/programs/plotinus.nix
diff --git a/nixos/modules/programs/plotinus.xml b/nixos/modules/programs/plotinus.xml
diff --git a/nixos/modules/programs/zsh/oh-my-zsh.nix b/nixos/modules/programs/zsh/oh-my-zsh.nix
diff --git a/nixos/modules/programs/zsh/oh-my-zsh.xml b/nixos/modules/programs/zsh/oh-my-zsh.xml
diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
diff --git a/nixos/modules/security/acme/default.xml b/nixos/modules/security/acme/default.xml
diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
diff --git a/nixos/modules/services/backup/borgbackup.xml b/nixos/modules/services/backup/borgbackup.xml
diff --git a/nixos/modules/services/databases/foundationdb.nix b/nixos/modules/services/databases/foundationdb.nix
diff --git a/nixos/modules/services/databases/foundationdb.xml b/nixos/modules/services/databases/foundationdb.xml
diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
diff --git a/nixos/modules/services/databases/postgresql.xml b/nixos/modules/services/databases/postgresql.xml
diff --git a/nixos/modules/services/desktops/flatpak.nix b/nixos/modules/services/desktops/flatpak.nix
diff --git a/nixos/modules/services/desktops/flatpak.xml b/nixos/modules/services/desktops/flatpak.xml
diff --git a/nixos/modules/services/development/blackfire.nix b/nixos/modules/services/development/blackfire.nix
diff --git a/nixos/modules/services/development/blackfire.xml b/nixos/modules/services/development/blackfire.xml
diff --git a/nixos/modules/services/editors/emacs.nix b/nixos/modules/services/editors/emacs.nix
diff --git a/nixos/modules/services/editors/emacs.xml b/nixos/modules/services/editors/emacs.xml
diff --git a/nixos/modules/services/hardware/trezord.nix b/nixos/modules/services/hardware/trezord.nix
diff --git a/nixos/modules/services/hardware/trezord.xml b/nixos/modules/services/hardware/trezord.xml
diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
diff --git a/nixos/modules/services/mail/mailman.xml b/nixos/modules/services/mail/mailman.xml
diff --git a/nixos/modules/services/matrix/mjolnir.nix b/nixos/modules/services/matrix/mjolnir.nix
diff --git a/nixos/modules/services/matrix/mjolnir.xml b/nixos/modules/services/matrix/mjolnir.xml
diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
diff --git a/nixos/modules/services/matrix/synapse.xml b/nixos/modules/services/matrix/synapse.xml
diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
diff --git a/nixos/modules/services/misc/gitlab.xml b/nixos/modules/services/misc/gitlab.xml
diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
diff --git a/nixos/modules/services/misc/sourcehut/default.xml b/nixos/modules/services/misc/sourcehut/default.xml
diff --git a/nixos/modules/services/misc/taskserver/default.nix b/nixos/modules/services/misc/taskserver/default.nix
diff --git a/nixos/modules/services/misc/taskserver/default.xml b/nixos/modules/services/misc/taskserver/default.xml
diff --git a/nixos/modules/services/misc/weechat.nix b/nixos/modules/services/misc/weechat.nix
diff --git a/nixos/modules/services/misc/weechat.xml b/nixos/modules/services/misc/weechat.xml
diff --git a/nixos/modules/services/monitoring/parsedmarc.nix b/nixos/modules/services/monitoring/parsedmarc.nix
diff --git a/nixos/modules/services/monitoring/parsedmarc.xml b/nixos/modules/services/monitoring/parsedmarc.xml
diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
diff --git a/nixos/modules/services/monitoring/prometheus/exporters.xml b/nixos/modules/services/monitoring/prometheus/exporters.xml
diff --git a/nixos/modules/services/network-filesystems/litestream/default.nix b/nixos/modules/services/network-filesystems/litestream/default.nix
diff --git a/nixos/modules/services/network-filesystems/litestream/default.xml b/nixos/modules/services/network-filesystems/litestream/default.xml
diff --git a/nixos/modules/services/networking/firefox-syncserver.nix b/nixos/modules/services/networking/firefox-syncserver.nix
diff --git a/nixos/modules/services/networking/firefox-syncserver.xml b/nixos/modules/services/networking/firefox-syncserver.xml
diff --git a/nixos/modules/services/networking/mosquitto.nix b/nixos/modules/services/networking/mosquitto.nix
diff --git a/nixos/modules/services/networking/mosquitto.xml b/nixos/modules/services/networking/mosquitto.xml
diff --git a/nixos/modules/services/networking/pleroma.nix b/nixos/modules/services/networking/pleroma.nix
diff --git a/nixos/modules/services/networking/pleroma.xml b/nixos/modules/services/networking/pleroma.xml
diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
diff --git a/nixos/modules/services/networking/prosody.xml b/nixos/modules/services/networking/prosody.xml
diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
diff --git a/nixos/modules/services/networking/yggdrasil.xml b/nixos/modules/services/networking/yggdrasil.xml
diff --git a/nixos/modules/services/search/meilisearch.nix b/nixos/modules/services/search/meilisearch.nix
diff --git a/nixos/modules/services/search/meilisearch.xml b/nixos/modules/services/search/meilisearch.xml
diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
diff --git a/nixos/modules/services/web-apps/akkoma.xml b/nixos/modules/services/web-apps/akkoma.xml
diff --git a/nixos/modules/services/web-apps/discourse.nix b/nixos/modules/services/web-apps/discourse.nix
diff --git a/nixos/modules/services/web-apps/discourse.xml b/nixos/modules/services/web-apps/discourse.xml
diff --git a/nixos/modules/services/web-apps/grocy.nix b/nixos/modules/services/web-apps/grocy.nix
diff --git a/nixos/modules/services/web-apps/grocy.xml b/nixos/modules/services/web-apps/grocy.xml
diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
diff --git a/nixos/modules/services/web-apps/jitsi-meet.xml b/nixos/modules/services/web-apps/jitsi-meet.xml
diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
diff --git a/nixos/modules/services/web-apps/keycloak.xml b/nixos/modules/services/web-apps/keycloak.xml
diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
diff --git a/nixos/modules/services/web-apps/lemmy.xml b/nixos/modules/services/web-apps/lemmy.xml
diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
diff --git a/nixos/modules/services/web-apps/matomo.xml b/nixos/modules/services/web-apps/matomo.xml
diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
diff --git a/nixos/modules/services/web-apps/nextcloud.xml b/nixos/modules/services/web-apps/nextcloud.xml
diff --git a/nixos/modules/services/web-apps/pict-rs.nix b/nixos/modules/services/web-apps/pict-rs.nix
diff --git a/nixos/modules/services/web-apps/pict-rs.xml b/nixos/modules/services/web-apps/pict-rs.xml
diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
diff --git a/nixos/modules/services/web-apps/plausible.xml b/nixos/modules/services/web-apps/plausible.xml
diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
diff --git a/nixos/modules/services/web-servers/garage.xml b/nixos/modules/services/web-servers/garage.xml
diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
diff --git a/nixos/modules/services/x11/desktop-managers/gnome.xml b/nixos/modules/services/x11/desktop-managers/gnome.xml
diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.nix b/nixos/modules/services/x11/desktop-managers/pantheon.nix
diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.xml b/nixos/modules/services/x11/desktop-managers/pantheon.xml
diff --git a/nixos/modules/system/boot/loader/external/external.nix b/nixos/modules/system/boot/loader/external/external.nix
diff --git a/nixos/modules/system/boot/loader/external/external.xml b/nixos/modules/system/boot/loader/external/external.xml

The whole patch: https://github.com/NixOS/nixpkgs/commit/0a6e6cf7e698a6a08a62d8863e2c66b36d5db0d9.patch
