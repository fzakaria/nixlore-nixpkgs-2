From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages: use node2nix 1.11.0
Date: Thu, 28 Apr 2022 03:29:50 +0000
Message-ID: <170722.patch.bce0542f5f96@nixpkgs.nixlore.dev>
In-Reply-To: <170722@nixpkgs.nixlore.dev>
References: <170722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170722/commits/bce0542f5f9606a18dc58ee2071f3538d1bcdc43
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web-ui/node-composition.nix               |    2 +-
 .../misc/ArchiSteamFarm/web-ui/update.sh      |    2 +-
 .../cluster/spacegun/generate-dependencies.sh |    2 +-
 .../cluster/spacegun/node-composition.nix     |    2 +-
 .../development/node-packages/composition.nix |    4 +-
 pkgs/development/node-packages/default.nix    |   38 -
 pkgs/development/node-packages/generate.sh    |    3 +-
 .../node-packages/node-env-1.9.0.nix          |  588 +++
 pkgs/development/node-packages/node-env.nix   |   32 +-
 .../node-packages/node-packages.nix           | 4686 ++++++++---------
 pkgs/misc/base16-builder/generate.sh          |    2 +-
 pkgs/misc/base16-builder/node-packages.nix    |    2 +-
 pkgs/servers/jellyfin/node-composition.nix    |    2 +-
 pkgs/servers/jellyfin/web-update.sh           |    2 +-
 .../generate-dependencies.sh                  |    2 +-
 .../node-composition.nix                      |    2 +-
 .../generate-dependencies.sh                  |    2 +-
 .../node-composition.nix                      |    2 +-
 .../webui/codemirror-promql/default.nix       |    2 +-
 .../prometheus/webui/update-web-deps.sh       |    7 +-
 .../prometheus/webui/webui/default.nix        |    2 +-
 pkgs/servers/mx-puppet-discord/generate.sh    |    2 +-
 .../mx-puppet-discord/node-composition.nix    |    2 +-
 pkgs/servers/psitransfer/generate.sh          |    2 +-
 pkgs/servers/psitransfer/node-composition.nix |    2 +-
 pkgs/servers/web-apps/cryptpad/generate.sh    |    2 +-
 .../web-apps/cryptpad/node-packages.nix       |    2 +-
 pkgs/servers/web-apps/ethercalc/generate.sh   |    2 +-
 .../web-apps/ethercalc/node-packages.nix      |    2 +-
 pkgs/servers/web-apps/whitebophir/generate.sh |    2 +-
 .../web-apps/whitebophir/node-packages.nix    |    2 +-
 pkgs/servers/zigbee2mqtt/node.nix             |    2 +-
 pkgs/servers/zigbee2mqtt/update.sh            |    2 +-
 pkgs/tools/audio/botamusique/default.nix      |    2 +-
 .../graphics/ldgallery/viewer/generate.sh     |    2 +-
 .../ldgallery/viewer/node-composition.nix     |    2 +-
 pkgs/tools/networking/airfield/deps.sh        |    2 +-
 pkgs/tools/networking/airfield/node.nix       |    2 +-
 .../package-management/nixui/generate.sh      |    2 +-
 pkgs/tools/package-management/nixui/nixui.nix |    2 +-
 pkgs/tools/security/onlykey/generate.sh       |    2 +-
 pkgs/tools/security/onlykey/onlykey.nix       |    2 +-
 42 files changed, 2946 insertions(+), 2482 deletions(-)
 create mode 100644 pkgs/development/node-packages/node-env-1.9.0.nix

[nixlore: this patch is 508812 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/misc/ArchiSteamFarm/web-ui/node-composition.nix b/pkgs/applications/misc/ArchiSteamFarm/web-ui/node-composition.nix
diff --git a/pkgs/applications/misc/ArchiSteamFarm/web-ui/update.sh b/pkgs/applications/misc/ArchiSteamFarm/web-ui/update.sh
diff --git a/pkgs/applications/networking/cluster/spacegun/generate-dependencies.sh b/pkgs/applications/networking/cluster/spacegun/generate-dependencies.sh
diff --git a/pkgs/applications/networking/cluster/spacegun/node-composition.nix b/pkgs/applications/networking/cluster/spacegun/node-composition.nix
diff --git a/pkgs/development/node-packages/composition.nix b/pkgs/development/node-packages/composition.nix
diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
diff --git a/pkgs/development/node-packages/generate.sh b/pkgs/development/node-packages/generate.sh
diff --git a/pkgs/development/node-packages/node-env-1.9.0.nix b/pkgs/development/node-packages/node-env-1.9.0.nix
diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/misc/base16-builder/generate.sh b/pkgs/misc/base16-builder/generate.sh
diff --git a/pkgs/misc/base16-builder/node-packages.nix b/pkgs/misc/base16-builder/node-packages.nix
diff --git a/pkgs/servers/jellyfin/node-composition.nix b/pkgs/servers/jellyfin/node-composition.nix
diff --git a/pkgs/servers/jellyfin/web-update.sh b/pkgs/servers/jellyfin/web-update.sh
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/generate-dependencies.sh b/pkgs/servers/matrix-synapse/matrix-appservice-irc/generate-dependencies.sh
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/node-composition.nix b/pkgs/servers/matrix-synapse/matrix-appservice-irc/node-composition.nix
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/generate-dependencies.sh b/pkgs/servers/matrix-synapse/matrix-appservice-slack/generate-dependencies.sh
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/node-composition.nix b/pkgs/servers/matrix-synapse/matrix-appservice-slack/node-composition.nix
diff --git a/pkgs/servers/monitoring/prometheus/webui/codemirror-promql/default.nix b/pkgs/servers/monitoring/prometheus/webui/codemirror-promql/default.nix
diff --git a/pkgs/servers/monitoring/prometheus/webui/update-web-deps.sh b/pkgs/servers/monitoring/prometheus/webui/update-web-deps.sh
diff --git a/pkgs/servers/monitoring/prometheus/webui/webui/default.nix b/pkgs/servers/monitoring/prometheus/webui/webui/default.nix
diff --git a/pkgs/servers/mx-puppet-discord/generate.sh b/pkgs/servers/mx-puppet-discord/generate.sh
diff --git a/pkgs/servers/mx-puppet-discord/node-composition.nix b/pkgs/servers/mx-puppet-discord/node-composition.nix
diff --git a/pkgs/servers/psitransfer/generate.sh b/pkgs/servers/psitransfer/generate.sh
diff --git a/pkgs/servers/psitransfer/node-composition.nix b/pkgs/servers/psitransfer/node-composition.nix
diff --git a/pkgs/servers/web-apps/cryptpad/generate.sh b/pkgs/servers/web-apps/cryptpad/generate.sh
diff --git a/pkgs/servers/web-apps/cryptpad/node-packages.nix b/pkgs/servers/web-apps/cryptpad/node-packages.nix
diff --git a/pkgs/servers/web-apps/ethercalc/generate.sh b/pkgs/servers/web-apps/ethercalc/generate.sh
diff --git a/pkgs/servers/web-apps/ethercalc/node-packages.nix b/pkgs/servers/web-apps/ethercalc/node-packages.nix
diff --git a/pkgs/servers/web-apps/whitebophir/generate.sh b/pkgs/servers/web-apps/whitebophir/generate.sh
diff --git a/pkgs/servers/web-apps/whitebophir/node-packages.nix b/pkgs/servers/web-apps/whitebophir/node-packages.nix
diff --git a/pkgs/servers/zigbee2mqtt/node.nix b/pkgs/servers/zigbee2mqtt/node.nix
diff --git a/pkgs/servers/zigbee2mqtt/update.sh b/pkgs/servers/zigbee2mqtt/update.sh
diff --git a/pkgs/tools/audio/botamusique/default.nix b/pkgs/tools/audio/botamusique/default.nix
diff --git a/pkgs/tools/graphics/ldgallery/viewer/generate.sh b/pkgs/tools/graphics/ldgallery/viewer/generate.sh
diff --git a/pkgs/tools/graphics/ldgallery/viewer/node-composition.nix b/pkgs/tools/graphics/ldgallery/viewer/node-composition.nix
diff --git a/pkgs/tools/networking/airfield/deps.sh b/pkgs/tools/networking/airfield/deps.sh
diff --git a/pkgs/tools/networking/airfield/node.nix b/pkgs/tools/networking/airfield/node.nix
diff --git a/pkgs/tools/package-management/nixui/generate.sh b/pkgs/tools/package-management/nixui/generate.sh
diff --git a/pkgs/tools/package-management/nixui/nixui.nix b/pkgs/tools/package-management/nixui/nixui.nix
diff --git a/pkgs/tools/security/onlykey/generate.sh b/pkgs/tools/security/onlykey/generate.sh
diff --git a/pkgs/tools/security/onlykey/onlykey.nix b/pkgs/tools/security/onlykey/onlykey.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/bce0542f5f9606a18dc58ee2071f3538d1bcdc43.patch
