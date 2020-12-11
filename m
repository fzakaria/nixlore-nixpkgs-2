From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nodePackages: update
Date: Fri, 11 Dec 2020 02:26:50 +0000
Message-ID: <106621.patch.d762cfe9367d@nixpkgs.nixlore.dev>
In-Reply-To: <106621@nixpkgs.nixlore.dev>
References: <106621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106621/commits/d762cfe9367dbbfae0e5b2f7de9bc0c31e66eeda
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/spacegun/node-composition.nix     |    2 +-
 .../matrix-recorder/composition.nix           |   21 -
 .../matrix-recorder/default.nix               |    2 +-
 .../matrix-recorder/generate.sh               |    9 +
 .../matrix-recorder/node-composition.nix      |   17 +
 .../matrix-recorder/node-env.nix              |   18 +-
 .../matrix-recorder/node-packages.nix         |  528 +--
 .../commitizen/node-composition.nix           |    2 +-
 .../commitizen/node-env.nix                   |    8 +-
 .../commitizen/node-packages.nix              | 1545 +++----
 .../misc/google-clasp/google-clasp.nix        |    2 +-
 .../misc/google-clasp/node-packages.nix       |  793 ++--
 .../development/node-packages/composition.nix |    4 +-
 pkgs/development/node-packages/node-env.nix   |    8 +-
 .../node-packages/node-packages.nix           | 3541 +++++++++--------
 .../web/newman/node-composition.nix           |    2 +-
 pkgs/development/web/newman/node-env.nix      |    8 +-
 pkgs/development/web/newman/node-packages.nix |  394 +-
 pkgs/development/web/remarkjs/default.nix     |    4 +-
 pkgs/development/web/remarkjs/generate.sh     |   10 +-
 .../web/remarkjs/node-packages.json           |   12 +
 .../web/remarkjs/node-packages.nix            | 1975 ++++-----
 pkgs/development/web/remarkjs/nodepkgs.nix    |   17 -
 pkgs/development/web/remarkjs/pkgs.json       |   12 -
 pkgs/development/web/remarkjs/remarkjs.nix    |   17 +
 .../node-packages-generated.nix               |  329 +-
 pkgs/misc/base16-builder/node-packages.nix    |    2 +-
 pkgs/misc/base16-builder/supplement.nix       |  149 +-
 .../node-composition.nix                      |    2 +-
 .../node-composition.nix                      |    2 +-
 .../web-apps/cryptpad/node-packages.nix       |    2 +-
 pkgs/servers/zigbee2mqtt/node.nix             |    2 +-
 .../networking/airfield/node-packages.nix     |  170 +-
 pkgs/tools/networking/airfield/node.nix       |    2 +-
 pkgs/tools/package-management/nixui/nixui.nix |    2 +-
 .../nixui/node-packages.nix                   |   22 +-
 36 files changed, 4737 insertions(+), 4898 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/matrix-recorder/composition.nix
 create mode 100755 pkgs/applications/networking/instant-messengers/matrix-recorder/generate.sh
 create mode 100644 pkgs/applications/networking/instant-messengers/matrix-recorder/node-composition.nix
 mode change 100644 => 100755 pkgs/development/web/remarkjs/generate.sh
 create mode 100644 pkgs/development/web/remarkjs/node-packages.json
 delete mode 100644 pkgs/development/web/remarkjs/nodepkgs.nix
 delete mode 100644 pkgs/development/web/remarkjs/pkgs.json
 create mode 100644 pkgs/development/web/remarkjs/remarkjs.nix

[nixlore: this patch is 938805 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/cluster/spacegun/node-composition.nix b/pkgs/applications/networking/cluster/spacegun/node-composition.nix
diff --git a/pkgs/applications/networking/instant-messengers/matrix-recorder/composition.nix b/pkgs/applications/networking/instant-messengers/matrix-recorder/composition.nix
diff --git a/pkgs/applications/networking/instant-messengers/matrix-recorder/default.nix b/pkgs/applications/networking/instant-messengers/matrix-recorder/default.nix
diff --git a/pkgs/applications/networking/instant-messengers/matrix-recorder/generate.sh b/pkgs/applications/networking/instant-messengers/matrix-recorder/generate.sh
diff --git a/pkgs/applications/networking/instant-messengers/matrix-recorder/node-composition.nix b/pkgs/applications/networking/instant-messengers/matrix-recorder/node-composition.nix
diff --git a/pkgs/applications/networking/instant-messengers/matrix-recorder/node-env.nix b/pkgs/applications/networking/instant-messengers/matrix-recorder/node-env.nix
diff --git a/pkgs/applications/networking/instant-messengers/matrix-recorder/node-packages.nix b/pkgs/applications/networking/instant-messengers/matrix-recorder/node-packages.nix
diff --git a/pkgs/applications/version-management/commitizen/node-composition.nix b/pkgs/applications/version-management/commitizen/node-composition.nix
diff --git a/pkgs/applications/version-management/commitizen/node-env.nix b/pkgs/applications/version-management/commitizen/node-env.nix
diff --git a/pkgs/applications/version-management/commitizen/node-packages.nix b/pkgs/applications/version-management/commitizen/node-packages.nix
diff --git a/pkgs/development/misc/google-clasp/google-clasp.nix b/pkgs/development/misc/google-clasp/google-clasp.nix
diff --git a/pkgs/development/misc/google-clasp/node-packages.nix b/pkgs/development/misc/google-clasp/node-packages.nix
diff --git a/pkgs/development/node-packages/composition.nix b/pkgs/development/node-packages/composition.nix
diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/development/web/newman/node-composition.nix b/pkgs/development/web/newman/node-composition.nix
diff --git a/pkgs/development/web/newman/node-env.nix b/pkgs/development/web/newman/node-env.nix
diff --git a/pkgs/development/web/newman/node-packages.nix b/pkgs/development/web/newman/node-packages.nix
diff --git a/pkgs/development/web/remarkjs/default.nix b/pkgs/development/web/remarkjs/default.nix
diff --git a/pkgs/development/web/remarkjs/generate.sh b/pkgs/development/web/remarkjs/generate.sh
diff --git a/pkgs/development/web/remarkjs/node-packages.json b/pkgs/development/web/remarkjs/node-packages.json
diff --git a/pkgs/development/web/remarkjs/node-packages.nix b/pkgs/development/web/remarkjs/node-packages.nix
diff --git a/pkgs/development/web/remarkjs/nodepkgs.nix b/pkgs/development/web/remarkjs/nodepkgs.nix
diff --git a/pkgs/development/web/remarkjs/pkgs.json b/pkgs/development/web/remarkjs/pkgs.json
diff --git a/pkgs/development/web/remarkjs/remarkjs.nix b/pkgs/development/web/remarkjs/remarkjs.nix
diff --git a/pkgs/misc/base16-builder/node-packages-generated.nix b/pkgs/misc/base16-builder/node-packages-generated.nix
diff --git a/pkgs/misc/base16-builder/node-packages.nix b/pkgs/misc/base16-builder/node-packages.nix
diff --git a/pkgs/misc/base16-builder/supplement.nix b/pkgs/misc/base16-builder/supplement.nix
diff --git a/pkgs/servers/matrix-appservice-discord/node-composition.nix b/pkgs/servers/matrix-appservice-discord/node-composition.nix
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/node-composition.nix b/pkgs/servers/matrix-synapse/matrix-appservice-slack/node-composition.nix
diff --git a/pkgs/servers/web-apps/cryptpad/node-packages.nix b/pkgs/servers/web-apps/cryptpad/node-packages.nix
diff --git a/pkgs/servers/zigbee2mqtt/node.nix b/pkgs/servers/zigbee2mqtt/node.nix
diff --git a/pkgs/tools/networking/airfield/node-packages.nix b/pkgs/tools/networking/airfield/node-packages.nix
diff --git a/pkgs/tools/networking/airfield/node.nix b/pkgs/tools/networking/airfield/node.nix
diff --git a/pkgs/tools/package-management/nixui/nixui.nix b/pkgs/tools/package-management/nixui/nixui.nix
diff --git a/pkgs/tools/package-management/nixui/node-packages.nix b/pkgs/tools/package-management/nixui/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d762cfe9367dbbfae0e5b2f7de9bc0c31e66eeda.patch
