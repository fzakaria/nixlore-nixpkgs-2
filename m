From: "Sander van der Burg" <svanderburg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nodePackages: regenerate with node2nix 1.9.0
Date: Fri, 22 Jan 2021 21:46:15 +0000
Message-ID: <110545.patch.3e385dc28574@nixpkgs.nixlore.dev>
In-Reply-To: <110545@nixpkgs.nixlore.dev>
References: <110545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110545/commits/3e385dc28574afd9fb130bf9cbc42f4382c75328
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/spacegun/node-composition.nix     |    8 +-
 .../cluster/spacegun/node-packages.nix        | 3727 +++++-----
 .../networking/n8n/node-composition.nix       |    8 +-
 pkgs/applications/networking/n8n/node-env.nix |   39 +-
 .../networking/n8n/node-packages.nix          | 1486 ++--
 .../commitizen/node-composition.nix           |    8 +-
 .../commitizen/node-env.nix                   |   45 +-
 .../commitizen/node-packages.nix              | 1868 ++---
 .../elm/packages/generate-node-packages.sh    |    4 +-
 .../elm/packages/node-composition.nix         |   10 +-
 .../compilers/elm/packages/node-env.nix       |  542 --
 .../compilers/elm/packages/node-packages.nix  | 1475 ++--
 .../misc/google-clasp/google-clasp.nix        |    8 +-
 .../misc/google-clasp/node-packages.nix       |  834 +--
 .../development/node-packages/composition.nix |    8 +-
 pkgs/development/node-packages/node-env.nix   |   91 +-
 .../node-packages/node-packages.nix           | 6464 ++++++++---------
 .../web/newman/node-composition.nix           |    8 +-
 pkgs/development/web/newman/node-env.nix      |   83 +-
 pkgs/development/web/newman/node-packages.nix |  759 +-
 .../web/remarkjs/node-packages.nix            | 2056 +++---
 pkgs/development/web/remarkjs/nodepkgs.nix    |    8 +-
 .../node-packages-generated.nix               |  333 +-
 pkgs/misc/base16-builder/node-packages.nix    |   10 +-
 pkgs/misc/base16-builder/supplement.nix       |  153 +-
 .../node-composition.nix                      |    8 +-
 .../matrix-appservice-slack/node-packages.nix | 1135 +--
 .../cryptpad/node-packages-generated.nix      |   40 +-
 .../web-apps/cryptpad/node-packages.nix       |    8 +-
 .../whitebophir/node-packages-generated.nix   |  154 +-
 .../web-apps/whitebophir/node-packages.nix    |    8 +-
 pkgs/servers/zigbee2mqtt/node-packages.nix    | 2787 +++++--
 pkgs/servers/zigbee2mqtt/node.nix             |    8 +-
 .../networking/airfield/node-packages.nix     |  174 +-
 pkgs/tools/networking/airfield/node.nix       |    8 +-
 pkgs/tools/package-management/nixui/nixui.nix |    8 +-
 .../nixui/node-packages.nix                   |   22 +-
 37 files changed, 12786 insertions(+), 11609 deletions(-)
 delete mode 100644 pkgs/development/compilers/elm/packages/node-env.nix

[nixlore: this patch is 2172539 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/cluster/spacegun/node-composition.nix b/pkgs/applications/networking/cluster/spacegun/node-composition.nix
diff --git a/pkgs/applications/networking/cluster/spacegun/node-packages.nix b/pkgs/applications/networking/cluster/spacegun/node-packages.nix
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
diff --git a/pkgs/tools/networking/airfield/node-packages.nix b/pkgs/tools/networking/airfield/node-packages.nix
diff --git a/pkgs/tools/networking/airfield/node.nix b/pkgs/tools/networking/airfield/node.nix
diff --git a/pkgs/tools/package-management/nixui/nixui.nix b/pkgs/tools/package-management/nixui/nixui.nix
diff --git a/pkgs/tools/package-management/nixui/node-packages.nix b/pkgs/tools/package-management/nixui/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/3e385dc28574afd9fb130bf9cbc42f4382c75328.patch
