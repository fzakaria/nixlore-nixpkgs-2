From: "Sander van der Burg" <svanderburg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] regenerate with node2nix 1.9.0 except zigbee2mqtt
Date: Mon, 25 Jan 2021 19:38:34 +0000
Message-ID: <110813.patch.84a097848e5b@nixpkgs.nixlore.dev>
In-Reply-To: <110813@nixpkgs.nixlore.dev>
References: <110813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110813/commits/84a097848e5b3ec86a449c132695ea65f5177932
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/spacegun/default.nix   |   15 +-
 .../cluster/spacegun/generate-dependencies.sh |    7 +
 .../cluster/spacegun/node-composition.nix     |    8 +-
 .../cluster/spacegun/node-packages.nix        | 3988 +++++++----------
 .../networking/cluster/spacegun/package.json  |    3 -
 .../networking/n8n/node-composition.nix       |    8 +-
 pkgs/applications/networking/n8n/node-env.nix |   39 +-
 .../networking/n8n/node-packages.nix          | 1614 ++++---
 .../misc/google-clasp/google-clasp.nix        |    8 +-
 .../misc/google-clasp/node-packages.nix       |  834 ++--
 .../development/node-packages/composition.nix |    8 +-
 pkgs/development/node-packages/node-env.nix   |   53 +-
 .../node-packages/node-packages.nix           | 2564 +++++------
 .../web/newman/node-composition.nix           |    8 +-
 pkgs/development/web/newman/node-env.nix      |   45 +-
 pkgs/development/web/newman/node-packages.nix |  789 ++--
 .../web/remarkjs/node-packages.nix            | 2058 ++++-----
 pkgs/development/web/remarkjs/nodepkgs.nix    |    8 +-
 .../node-packages-generated.nix               |  333 +-
 pkgs/misc/base16-builder/node-packages.nix    |   10 +-
 pkgs/misc/base16-builder/supplement.nix       |  153 +-
 .../matrix-appservice-slack/default.nix       |   14 +-
 .../generate-dependencies.sh                  |   14 +-
 .../node-composition.nix                      |    8 +-
 .../matrix-appservice-slack/node-packages.nix | 1259 +++---
 .../matrix-appservice-slack/package.json      |    3 -
 .../cryptpad/node-packages-generated.nix      |   40 +-
 .../web-apps/cryptpad/node-packages.nix       |    8 +-
 .../whitebophir/node-packages-generated.nix   |  164 +-
 .../web-apps/whitebophir/node-packages.nix    |    8 +-
 pkgs/servers/zigbee2mqtt/node-env.nix         |  548 +++
 pkgs/servers/zigbee2mqtt/node.nix             |    2 +-
 .../graphics/ldgallery/viewer/generate.sh     |    8 +-
 .../ldgallery/viewer/node-composition.nix     |    8 +-
 .../ldgallery/viewer/node-packages.nix        |   18 +-
 .../networking/airfield/node-packages.nix     |  174 +-
 pkgs/tools/networking/airfield/node.nix       |    8 +-
 pkgs/tools/package-management/nixui/nixui.nix |    8 +-
 .../nixui/node-packages.nix                   |   22 +-
 39 files changed, 7661 insertions(+), 7206 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/spacegun/package.json
 mode change 100644 => 100755 pkgs/servers/matrix-synapse/matrix-appservice-slack/generate-dependencies.sh
 delete mode 100644 pkgs/servers/matrix-synapse/matrix-appservice-slack/package.json
 create mode 100644 pkgs/servers/zigbee2mqtt/node-env.nix

[nixlore: this patch is 1372987 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/cluster/spacegun/default.nix b/pkgs/applications/networking/cluster/spacegun/default.nix
diff --git a/pkgs/applications/networking/cluster/spacegun/generate-dependencies.sh b/pkgs/applications/networking/cluster/spacegun/generate-dependencies.sh
diff --git a/pkgs/applications/networking/cluster/spacegun/node-composition.nix b/pkgs/applications/networking/cluster/spacegun/node-composition.nix
diff --git a/pkgs/applications/networking/cluster/spacegun/node-packages.nix b/pkgs/applications/networking/cluster/spacegun/node-packages.nix
diff --git a/pkgs/applications/networking/cluster/spacegun/package.json b/pkgs/applications/networking/cluster/spacegun/package.json
diff --git a/pkgs/applications/networking/n8n/node-composition.nix b/pkgs/applications/networking/n8n/node-composition.nix
diff --git a/pkgs/applications/networking/n8n/node-env.nix b/pkgs/applications/networking/n8n/node-env.nix
diff --git a/pkgs/applications/networking/n8n/node-packages.nix b/pkgs/applications/networking/n8n/node-packages.nix
diff --git a/pkgs/development/misc/google-clasp/google-clasp.nix b/pkgs/development/misc/google-clasp/google-clasp.nix
diff --git a/pkgs/development/misc/google-clasp/node-packages.nix b/pkgs/development/misc/google-clasp/node-packages.nix
diff --git a/pkgs/development/node-packages/composition.nix b/pkgs/development/node-packages/composition.nix
diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/development/web/newman/node-composition.nix b/pkgs/development/web/newman/node-composition.nix
diff --git a/pkgs/development/web/newman/node-env.nix b/pkgs/development/web/newman/node-env.nix
diff --git a/pkgs/development/web/newman/node-packages.nix b/pkgs/development/web/newman/node-packages.nix
diff --git a/pkgs/development/web/remarkjs/node-packages.nix b/pkgs/development/web/remarkjs/node-packages.nix
diff --git a/pkgs/development/web/remarkjs/nodepkgs.nix b/pkgs/development/web/remarkjs/nodepkgs.nix
diff --git a/pkgs/misc/base16-builder/node-packages-generated.nix b/pkgs/misc/base16-builder/node-packages-generated.nix
diff --git a/pkgs/misc/base16-builder/node-packages.nix b/pkgs/misc/base16-builder/node-packages.nix
diff --git a/pkgs/misc/base16-builder/supplement.nix b/pkgs/misc/base16-builder/supplement.nix
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/generate-dependencies.sh b/pkgs/servers/matrix-synapse/matrix-appservice-slack/generate-dependencies.sh
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/node-composition.nix b/pkgs/servers/matrix-synapse/matrix-appservice-slack/node-composition.nix
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/node-packages.nix b/pkgs/servers/matrix-synapse/matrix-appservice-slack/node-packages.nix
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/package.json b/pkgs/servers/matrix-synapse/matrix-appservice-slack/package.json
diff --git a/pkgs/servers/web-apps/cryptpad/node-packages-generated.nix b/pkgs/servers/web-apps/cryptpad/node-packages-generated.nix
diff --git a/pkgs/servers/web-apps/cryptpad/node-packages.nix b/pkgs/servers/web-apps/cryptpad/node-packages.nix
diff --git a/pkgs/servers/web-apps/whitebophir/node-packages-generated.nix b/pkgs/servers/web-apps/whitebophir/node-packages-generated.nix
diff --git a/pkgs/servers/web-apps/whitebophir/node-packages.nix b/pkgs/servers/web-apps/whitebophir/node-packages.nix
diff --git a/pkgs/servers/zigbee2mqtt/node-env.nix b/pkgs/servers/zigbee2mqtt/node-env.nix
diff --git a/pkgs/servers/zigbee2mqtt/node.nix b/pkgs/servers/zigbee2mqtt/node.nix
diff --git a/pkgs/tools/graphics/ldgallery/viewer/generate.sh b/pkgs/tools/graphics/ldgallery/viewer/generate.sh
diff --git a/pkgs/tools/graphics/ldgallery/viewer/node-composition.nix b/pkgs/tools/graphics/ldgallery/viewer/node-composition.nix
diff --git a/pkgs/tools/graphics/ldgallery/viewer/node-packages.nix b/pkgs/tools/graphics/ldgallery/viewer/node-packages.nix
diff --git a/pkgs/tools/networking/airfield/node-packages.nix b/pkgs/tools/networking/airfield/node-packages.nix
diff --git a/pkgs/tools/networking/airfield/node.nix b/pkgs/tools/networking/airfield/node.nix
diff --git a/pkgs/tools/package-management/nixui/nixui.nix b/pkgs/tools/package-management/nixui/nixui.nix
diff --git a/pkgs/tools/package-management/nixui/node-packages.nix b/pkgs/tools/package-management/nixui/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/84a097848e5b3ec86a449c132695ea65f5177932.patch
