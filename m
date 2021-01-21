From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] node: update separately-packaged projects to node2nix 1.9.0
Date: Thu, 21 Jan 2021 21:24:46 +0000
Message-ID: <110394.patch.f00ff7b27013@nixpkgs.nixlore.dev>
In-Reply-To: <110394@nixpkgs.nixlore.dev>
References: <110394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110394/commits/f00ff7b27013fc45cbd385294197a8fe44c9f60e
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't update zigbee2mqtt beyond the bare necessities because it
somehow confused nixpkgs-review

Didn't update spacegun beyond the bare necessities because it wouldn't
build anymore after the update.
---
 .../cluster/spacegun/generate-dependencies.sh |    7 +-
 .../cluster/spacegun/node-composition.nix     |    6 +-
 .../development/misc/google-clasp/generate.sh |    8 +-
 .../misc/google-clasp/google-clasp.nix        |    8 +-
 .../misc/google-clasp/node-packages.nix       |  834 +++----
 pkgs/development/web/remarkjs/generate.sh     |    4 +-
 .../web/remarkjs/node-packages.nix            | 2056 ++++++++---------
 pkgs/development/web/remarkjs/nodepkgs.nix    |    8 +-
 pkgs/misc/base16-builder/generate.sh          |    8 +-
 .../node-packages-generated.nix               |  333 +--
 pkgs/misc/base16-builder/node-packages.nix    |   10 +-
 pkgs/misc/base16-builder/supplement.nix       |  153 +-
 .../generate-dependencies.sh                  |    0
 .../node-composition.nix                      |    8 +-
 .../matrix-appservice-slack/node-packages.nix | 1135 +++++----
 .../cryptpad/node-packages-generated.nix      |   40 +-
 .../web-apps/cryptpad/node-packages.nix       |    8 +-
 pkgs/servers/web-apps/whitebophir/generate.sh |    7 +-
 .../whitebophir/node-packages-generated.nix   |  154 +-
 .../web-apps/whitebophir/node-packages.nix    |    8 +-
 pkgs/servers/zigbee2mqtt/node.nix             |    4 +-
 .../ldgallery/viewer/node-composition.nix     |    8 +-
 .../ldgallery/viewer/node-packages.nix        |   18 +-
 pkgs/tools/networking/airfield/deps.sh        |    7 +-
 .../networking/airfield/node-packages.nix     |  174 +-
 pkgs/tools/networking/airfield/node.nix       |    8 +-
 .../package-management/nixui/generate.sh      |    7 +-
 pkgs/tools/package-management/nixui/nixui.nix |    8 +-
 .../nixui/node-packages.nix                   |   22 +-
 29 files changed, 2503 insertions(+), 2548 deletions(-)
 mode change 100644 => 100755 pkgs/applications/networking/cluster/spacegun/generate-dependencies.sh
 mode change 100644 => 100755 pkgs/development/web/remarkjs/generate.sh
 mode change 100644 => 100755 pkgs/servers/matrix-synapse/matrix-appservice-slack/generate-dependencies.sh

[nixlore: this patch is 459117 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/cluster/spacegun/generate-dependencies.sh b/pkgs/applications/networking/cluster/spacegun/generate-dependencies.sh
diff --git a/pkgs/applications/networking/cluster/spacegun/node-composition.nix b/pkgs/applications/networking/cluster/spacegun/node-composition.nix
diff --git a/pkgs/development/misc/google-clasp/generate.sh b/pkgs/development/misc/google-clasp/generate.sh
diff --git a/pkgs/development/misc/google-clasp/google-clasp.nix b/pkgs/development/misc/google-clasp/google-clasp.nix
diff --git a/pkgs/development/misc/google-clasp/node-packages.nix b/pkgs/development/misc/google-clasp/node-packages.nix
diff --git a/pkgs/development/web/remarkjs/generate.sh b/pkgs/development/web/remarkjs/generate.sh
diff --git a/pkgs/development/web/remarkjs/node-packages.nix b/pkgs/development/web/remarkjs/node-packages.nix
diff --git a/pkgs/development/web/remarkjs/nodepkgs.nix b/pkgs/development/web/remarkjs/nodepkgs.nix
diff --git a/pkgs/misc/base16-builder/generate.sh b/pkgs/misc/base16-builder/generate.sh
diff --git a/pkgs/misc/base16-builder/node-packages-generated.nix b/pkgs/misc/base16-builder/node-packages-generated.nix
diff --git a/pkgs/misc/base16-builder/node-packages.nix b/pkgs/misc/base16-builder/node-packages.nix
diff --git a/pkgs/misc/base16-builder/supplement.nix b/pkgs/misc/base16-builder/supplement.nix
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/generate-dependencies.sh b/pkgs/servers/matrix-synapse/matrix-appservice-slack/generate-dependencies.sh
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/node-composition.nix b/pkgs/servers/matrix-synapse/matrix-appservice-slack/node-composition.nix
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/node-packages.nix b/pkgs/servers/matrix-synapse/matrix-appservice-slack/node-packages.nix
diff --git a/pkgs/servers/web-apps/cryptpad/node-packages-generated.nix b/pkgs/servers/web-apps/cryptpad/node-packages-generated.nix
diff --git a/pkgs/servers/web-apps/cryptpad/node-packages.nix b/pkgs/servers/web-apps/cryptpad/node-packages.nix
diff --git a/pkgs/servers/web-apps/whitebophir/generate.sh b/pkgs/servers/web-apps/whitebophir/generate.sh
diff --git a/pkgs/servers/web-apps/whitebophir/node-packages-generated.nix b/pkgs/servers/web-apps/whitebophir/node-packages-generated.nix
diff --git a/pkgs/servers/web-apps/whitebophir/node-packages.nix b/pkgs/servers/web-apps/whitebophir/node-packages.nix
diff --git a/pkgs/servers/zigbee2mqtt/node.nix b/pkgs/servers/zigbee2mqtt/node.nix
diff --git a/pkgs/tools/graphics/ldgallery/viewer/node-composition.nix b/pkgs/tools/graphics/ldgallery/viewer/node-composition.nix
diff --git a/pkgs/tools/graphics/ldgallery/viewer/node-packages.nix b/pkgs/tools/graphics/ldgallery/viewer/node-packages.nix
diff --git a/pkgs/tools/networking/airfield/deps.sh b/pkgs/tools/networking/airfield/deps.sh
diff --git a/pkgs/tools/networking/airfield/node-packages.nix b/pkgs/tools/networking/airfield/node-packages.nix
diff --git a/pkgs/tools/networking/airfield/node.nix b/pkgs/tools/networking/airfield/node.nix
diff --git a/pkgs/tools/package-management/nixui/generate.sh b/pkgs/tools/package-management/nixui/generate.sh
diff --git a/pkgs/tools/package-management/nixui/nixui.nix b/pkgs/tools/package-management/nixui/nixui.nix
diff --git a/pkgs/tools/package-management/nixui/node-packages.nix b/pkgs/tools/package-management/nixui/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f00ff7b27013fc45cbd385294197a8fe44c9f60e.patch
