From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: replace SRI hashes
Date: Thu, 04 Jun 2020 16:56:53 +0000
Message-ID: <89490.patch.63ce67624663@nixpkgs.nixlore.dev>
In-Reply-To: <89490@nixpkgs.nixlore.dev>
References: <89490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89490/commits/63ce6762466342c8fed8fa33c7e30ace9e340a58
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/fluxus/default.nix |    2 +-
 pkgs/applications/graphics/imv/default.nix    |    2 +-
 .../misc/mysql-workbench/default.nix          |    2 +-
 .../networking/cawbird/default.nix            |    2 +-
 .../cluster/spacegun/node-packages.nix        | 1330 ++++-----
 .../matrix-recorder/node-packages.nix         |  126 +-
 .../newsreaders/liferea/default.nix           |    2 +-
 pkgs/applications/office/scribus/unstable.nix |    2 +-
 .../window-managers/wmfs/default.nix          |    2 +-
 .../gnome-3/core/gnome-dictionary/default.nix |    2 +-
 .../compilers/elm/packages/node-packages.nix  |  740 ++---
 .../libraries/civetweb/default.nix            |    2 +-
 .../libmysqlconnectorcpp/default.nix          |    2 +-
 .../libraries/multipart-parser-c/default.nix  |    2 +-
 .../development/libraries/speechd/default.nix |    2 +-
 pkgs/development/libraries/ticpp/default.nix  |    2 +-
 .../misc/google-clasp/node-packages.nix       |  178 +-
 .../node-packages/node-packages-v10.nix       | 2410 ++++++++---------
 .../node-packages/node-packages-v12.nix       |  248 +-
 .../node-packages/node-packages-v13.nix       |  124 +-
 .../python-modules/alot/default.nix           |    2 +-
 .../django-simple-captcha/default.nix         |    2 +-
 .../fritzconnection/default.nix               |    2 +-
 .../python-modules/imgaug/default.nix         |    2 +-
 .../python-modules/papis/default.nix          |    2 +-
 .../tools/ofono-phonesim/default.nix          |    2 +-
 pkgs/development/tools/poetry/poetry.lock     |    2 +-
 .../web/remarkjs/node-packages.nix            |  302 +--
 pkgs/games/pingus/default.nix                 |    2 +-
 pkgs/games/ultrastardx/default.nix            |    2 +-
 .../node-packages-generated.nix               |  128 +-
 pkgs/misc/base16-builder/supplement.nix       |   76 +-
 pkgs/misc/tpm2-pkcs11/default.nix             |    2 +-
 .../matrix-appservice-slack/node-packages.nix |  478 ++--
 pkgs/servers/matterbridge/default.nix         |    4 +-
 .../cryptpad/node-packages-generated.nix      |   70 +-
 pkgs/tools/admin/aws-rotate-key/default.nix   |    2 +-
 pkgs/tools/graphics/shotgun/default.nix       |    4 +-
 pkgs/tools/misc/h/default.nix                 |    2 +-
 .../networking/airfield/node-packages.nix     |   58 +-
 pkgs/tools/package-management/nix/default.nix |    2 +-
 .../nixui/node-packages.nix                   |    2 +-
 .../security/gnupg-pkcs11-scd/default.nix     |    2 +-
 43 files changed, 3166 insertions(+), 3166 deletions(-)

[nixlore: this patch is 1401403 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/graphics/fluxus/default.nix b/pkgs/applications/graphics/fluxus/default.nix
diff --git a/pkgs/applications/graphics/imv/default.nix b/pkgs/applications/graphics/imv/default.nix
diff --git a/pkgs/applications/misc/mysql-workbench/default.nix b/pkgs/applications/misc/mysql-workbench/default.nix
diff --git a/pkgs/applications/networking/cawbird/default.nix b/pkgs/applications/networking/cawbird/default.nix
diff --git a/pkgs/applications/networking/cluster/spacegun/node-packages.nix b/pkgs/applications/networking/cluster/spacegun/node-packages.nix
diff --git a/pkgs/applications/networking/instant-messengers/matrix-recorder/node-packages.nix b/pkgs/applications/networking/instant-messengers/matrix-recorder/node-packages.nix
diff --git a/pkgs/applications/networking/newsreaders/liferea/default.nix b/pkgs/applications/networking/newsreaders/liferea/default.nix
diff --git a/pkgs/applications/office/scribus/unstable.nix b/pkgs/applications/office/scribus/unstable.nix
diff --git a/pkgs/applications/window-managers/wmfs/default.nix b/pkgs/applications/window-managers/wmfs/default.nix
diff --git a/pkgs/desktops/gnome-3/core/gnome-dictionary/default.nix b/pkgs/desktops/gnome-3/core/gnome-dictionary/default.nix
diff --git a/pkgs/development/compilers/elm/packages/node-packages.nix b/pkgs/development/compilers/elm/packages/node-packages.nix
diff --git a/pkgs/development/libraries/civetweb/default.nix b/pkgs/development/libraries/civetweb/default.nix
diff --git a/pkgs/development/libraries/libmysqlconnectorcpp/default.nix b/pkgs/development/libraries/libmysqlconnectorcpp/default.nix
diff --git a/pkgs/development/libraries/multipart-parser-c/default.nix b/pkgs/development/libraries/multipart-parser-c/default.nix
diff --git a/pkgs/development/libraries/speechd/default.nix b/pkgs/development/libraries/speechd/default.nix
diff --git a/pkgs/development/libraries/ticpp/default.nix b/pkgs/development/libraries/ticpp/default.nix
diff --git a/pkgs/development/misc/google-clasp/node-packages.nix b/pkgs/development/misc/google-clasp/node-packages.nix
diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix
diff --git a/pkgs/development/node-packages/node-packages-v12.nix b/pkgs/development/node-packages/node-packages-v12.nix
diff --git a/pkgs/development/node-packages/node-packages-v13.nix b/pkgs/development/node-packages/node-packages-v13.nix
diff --git a/pkgs/development/python-modules/alot/default.nix b/pkgs/development/python-modules/alot/default.nix
diff --git a/pkgs/development/python-modules/django-simple-captcha/default.nix b/pkgs/development/python-modules/django-simple-captcha/default.nix
diff --git a/pkgs/development/python-modules/fritzconnection/default.nix b/pkgs/development/python-modules/fritzconnection/default.nix
diff --git a/pkgs/development/python-modules/imgaug/default.nix b/pkgs/development/python-modules/imgaug/default.nix
diff --git a/pkgs/development/python-modules/papis/default.nix b/pkgs/development/python-modules/papis/default.nix
diff --git a/pkgs/development/tools/ofono-phonesim/default.nix b/pkgs/development/tools/ofono-phonesim/default.nix
diff --git a/pkgs/development/tools/poetry/poetry.lock b/pkgs/development/tools/poetry/poetry.lock
diff --git a/pkgs/development/web/remarkjs/node-packages.nix b/pkgs/development/web/remarkjs/node-packages.nix
diff --git a/pkgs/games/pingus/default.nix b/pkgs/games/pingus/default.nix
diff --git a/pkgs/games/ultrastardx/default.nix b/pkgs/games/ultrastardx/default.nix
diff --git a/pkgs/misc/base16-builder/node-packages-generated.nix b/pkgs/misc/base16-builder/node-packages-generated.nix
diff --git a/pkgs/misc/base16-builder/supplement.nix b/pkgs/misc/base16-builder/supplement.nix
diff --git a/pkgs/misc/tpm2-pkcs11/default.nix b/pkgs/misc/tpm2-pkcs11/default.nix
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/node-packages.nix b/pkgs/servers/matrix-synapse/matrix-appservice-slack/node-packages.nix
diff --git a/pkgs/servers/matterbridge/default.nix b/pkgs/servers/matterbridge/default.nix
diff --git a/pkgs/servers/web-apps/cryptpad/node-packages-generated.nix b/pkgs/servers/web-apps/cryptpad/node-packages-generated.nix
diff --git a/pkgs/tools/admin/aws-rotate-key/default.nix b/pkgs/tools/admin/aws-rotate-key/default.nix
diff --git a/pkgs/tools/graphics/shotgun/default.nix b/pkgs/tools/graphics/shotgun/default.nix
diff --git a/pkgs/tools/misc/h/default.nix b/pkgs/tools/misc/h/default.nix
diff --git a/pkgs/tools/networking/airfield/node-packages.nix b/pkgs/tools/networking/airfield/node-packages.nix
diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
diff --git a/pkgs/tools/package-management/nixui/node-packages.nix b/pkgs/tools/package-management/nixui/node-packages.nix
diff --git a/pkgs/tools/security/gnupg-pkcs11-scd/default.nix b/pkgs/tools/security/gnupg-pkcs11-scd/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/63ce6762466342c8fed8fa33c7e30ace9e340a58.patch
