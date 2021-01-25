From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nodePackages: regenerate with node2nix 1.9.0"
Date: Mon, 25 Jan 2021 10:32:39 +0000
Message-ID: <110752.patch.3cd31450a135@nixpkgs.nixlore.dev>
In-Reply-To: <110752@nixpkgs.nixlore.dev>
References: <110752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110752/commits/3cd31450a13501ebb2c6851a59e81a60fdc38cab
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/spacegun/default.nix   |   15 +-
 .../cluster/spacegun/generate-dependencies.sh |    7 -
 .../cluster/spacegun/node-composition.nix     |    8 +-
 .../cluster/spacegun/node-packages.nix        | 3992 +++++-----
 .../networking/cluster/spacegun/package.json  |    3 +
 .../networking/n8n/node-composition.nix       |    8 +-
 pkgs/applications/networking/n8n/node-env.nix |   39 +-
 .../networking/n8n/node-packages.nix          | 1486 ++--
 .../commitizen/node-composition.nix           |    8 +-
 .../commitizen/node-env.nix                   |   45 +-
 .../commitizen/node-packages.nix              | 1868 +++--
 .../elm/packages/generate-node-packages.sh    |    4 +-
 .../elm/packages/node-composition.nix         |   10 +-
 .../compilers/elm/packages/node-env.nix       |  542 ++
 .../compilers/elm/packages/node-packages.nix  | 1475 ++--
 .../misc/google-clasp/google-clasp.nix        |    8 +-
 .../misc/google-clasp/node-packages.nix       |  834 ++-
 .../development/node-packages/composition.nix |    8 +-
 pkgs/development/node-packages/node-env.nix   |   91 +-
 .../node-packages/node-packages.nix           | 6464 +++++++++--------
 .../web/newman/node-composition.nix           |    8 +-
 pkgs/development/web/newman/node-env.nix      |   83 +-
 pkgs/development/web/newman/node-packages.nix |  759 +-
 .../web/remarkjs/node-packages.nix            | 2056 +++---
 pkgs/development/web/remarkjs/nodepkgs.nix    |    8 +-
 .../node-packages-generated.nix               |  333 +-
 pkgs/misc/base16-builder/node-packages.nix    |   10 +-
 pkgs/misc/base16-builder/supplement.nix       |  153 +-
 .../node-composition.nix                      |    8 +-
 .../matrix-appservice-slack/node-packages.nix | 1135 ++-
 .../cryptpad/node-packages-generated.nix      |   40 +-
 .../web-apps/cryptpad/node-packages.nix       |    8 +-
 .../whitebophir/node-packages-generated.nix   |  154 +-
 .../web-apps/whitebophir/node-packages.nix    |    8 +-
 pkgs/servers/zigbee2mqtt/node-packages.nix    | 2777 ++-----
 pkgs/servers/zigbee2mqtt/node.nix             |    8 +-
 .../graphics/ldgallery/viewer/generate.sh     |    8 +-
 .../ldgallery/viewer/node-composition.nix     |    8 +-
 .../ldgallery/viewer/node-packages.nix        |   18 +-
 .../networking/airfield/node-packages.nix     |  174 +-
 pkgs/tools/networking/airfield/node.nix       |    8 +-
 pkgs/tools/package-management/nixui/nixui.nix |    8 +-
 .../nixui/node-packages.nix                   |   22 +-
 43 files changed, 12124 insertions(+), 12585 deletions(-)
 create mode 100644 pkgs/applications/networking/cluster/spacegun/package.json
 create mode 100644 pkgs/development/compilers/elm/packages/node-env.nix

[nixlore: this patch is 2173640 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/cluster/spacegun/default.nix b/pkgs/applications/networking/cluster/spacegun/default.nix
diff --git a/pkgs/applications/networking/cluster/spacegun/generate-dependencies.sh b/pkgs/applications/networking/cluster/spacegun/generate-dependencies.sh
diff --git a/pkgs/applications/networking/cluster/spacegun/node-composition.nix b/pkgs/applications/networking/cluster/spacegun/node-composition.nix
diff --git a/pkgs/applications/networking/cluster/spacegun/node-packages.nix b/pkgs/applications/networking/cluster/spacegun/node-packages.nix
diff --git a/pkgs/applications/networking/cluster/spacegun/package.json b/pkgs/applications/networking/cluster/spacegun/package.json
diff --git a/pkgs/applications/networking/n8n/node-composition.nix b/pkgs/applications/networking/n8n/node-composition.nix
diff --git a/pkgs/applications/networking/n8n/node-env.nix b/pkgs/applications/networking/n8n/node-env.nix
diff --git a/pkgs/applications/networking/n8n/node-packages.nix b/pkgs/applications/networking/n8n/node-packages.nix
diff --git a/pkgs/applications/version-management/commitizen/node-composition.nix b/pkgs/applications/version-management/commitizen/node-composition.nix
diff --git a/pkgs/applications/version-management/commitizen/node-env.nix b/pkgs/applications/version-management/commitizen/node-env.nix
diff --git a/pkgs/applications/version-management/commitizen/node-packages.nix b/pkgs/applications/version-management/commitizen/node-packages.nix
diff --git a/pkgs/development/compilers/elm/packages/generate-node-packages.sh b/pkgs/development/compilers/elm/packages/generate-node-packages.sh
diff --git a/pkgs/development/compilers/elm/packages/node-composition.nix b/pkgs/development/compilers/elm/packages/node-composition.nix
diff --git a/pkgs/development/compilers/elm/packages/node-env.nix b/pkgs/development/compilers/elm/packages/node-env.nix
diff --git a/pkgs/development/compilers/elm/packages/node-packages.nix b/pkgs/development/compilers/elm/packages/node-packages.nix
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
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/node-composition.nix b/pkgs/servers/matrix-synapse/matrix-appservice-slack/node-composition.nix
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/node-packages.nix b/pkgs/servers/matrix-synapse/matrix-appservice-slack/node-packages.nix
diff --git a/pkgs/servers/web-apps/cryptpad/node-packages-generated.nix b/pkgs/servers/web-apps/cryptpad/node-packages-generated.nix
diff --git a/pkgs/servers/web-apps/cryptpad/node-packages.nix b/pkgs/servers/web-apps/cryptpad/node-packages.nix
diff --git a/pkgs/servers/web-apps/whitebophir/node-packages-generated.nix b/pkgs/servers/web-apps/whitebophir/node-packages-generated.nix
diff --git a/pkgs/servers/web-apps/whitebophir/node-packages.nix b/pkgs/servers/web-apps/whitebophir/node-packages.nix
diff --git a/pkgs/servers/zigbee2mqtt/node-packages.nix b/pkgs/servers/zigbee2mqtt/node-packages.nix
diff --git a/pkgs/servers/zigbee2mqtt/node.nix b/pkgs/servers/zigbee2mqtt/node.nix
diff --git a/pkgs/tools/graphics/ldgallery/viewer/generate.sh b/pkgs/tools/graphics/ldgallery/viewer/generate.sh
diff --git a/pkgs/tools/graphics/ldgallery/viewer/node-composition.nix b/pkgs/tools/graphics/ldgallery/viewer/node-composition.nix
diff --git a/pkgs/tools/graphics/ldgallery/viewer/node-packages.nix b/pkgs/tools/graphics/ldgallery/viewer/node-packages.nix
diff --git a/pkgs/tools/networking/airfield/node-packages.nix b/pkgs/tools/networking/airfield/node-packages.nix
diff --git a/pkgs/tools/networking/airfield/node.nix b/pkgs/tools/networking/airfield/node.nix
diff --git a/pkgs/tools/package-management/nixui/nixui.nix b/pkgs/tools/package-management/nixui/nixui.nix
diff --git a/pkgs/tools/package-management/nixui/node-packages.nix b/pkgs/tools/package-management/nixui/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/3cd31450a13501ebb2c6851a59e81a60fdc38cab.patch
