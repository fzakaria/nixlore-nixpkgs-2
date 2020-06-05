From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "treewide: replace base64 encoded hashes"
Date: Fri, 05 Jun 2020 03:00:43 +0000
Message-ID: <89520.patch.a9a07bc0d79f@nixpkgs.nixlore.dev>
In-Reply-To: <89520@nixpkgs.nixlore.dev>
References: <89520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89520/commits/a9a07bc0d79f20bf8df8cfe0387ef36d21dbd6e9
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 7b3a2963d1e8901df0d2b872485e14df4889c99a.
---
 pkgs/applications/audio/lingot/default.nix    |    2 +-
 .../audio/lsp-plugins/default.nix             |    2 +-
 .../editors/gnome-builder/default.nix         |    2 +-
 pkgs/applications/graphics/gimp/default.nix   |    2 +-
 .../graphics/inkscape/default.nix             |    2 +-
 pkgs/applications/misc/almanah/default.nix    |    2 +-
 .../cluster/spacegun/node-packages.nix        | 1392 +++----
 .../matrix-recorder/node-packages.nix         |  126 +-
 .../telepathy/mission-control/default.nix     |    2 +-
 .../networking/modem-manager-gui/default.nix  |    2 +-
 pkgs/applications/office/scribus/unstable.nix |    4 +-
 .../machine-learning/shogun/default.nix       |    2 +-
 .../version-management/sourcehut/builds.nix   |    2 +-
 .../version-management/sourcehut/core.nix     |    2 +-
 .../version-management/sourcehut/dispatch.nix |    2 +-
 .../version-management/sourcehut/git.nix      |    2 +-
 .../version-management/sourcehut/hg.nix       |    2 +-
 .../version-management/sourcehut/lists.nix    |    2 +-
 .../version-management/sourcehut/man.nix      |    2 +-
 .../version-management/sourcehut/meta.nix     |    2 +-
 .../version-management/sourcehut/paste.nix    |    2 +-
 .../version-management/sourcehut/scm.nix      |    2 +-
 .../version-management/sourcehut/todo.nix     |    2 +-
 pkgs/data/fonts/joypixels/default.nix         |    2 +-
 .../deepin/go-gir-generator/default.nix       |    2 +-
 .../gnome-3/apps/gnome-clocks/default.nix     |    2 +-
 .../gnome-3/apps/gnome-logs/default.nix       |    2 +-
 .../gnome-3/core/gnome-shell/default.nix      |    4 +-
 .../gnome-3/core/simple-scan/default.nix      |    2 +-
 .../extensions/appindicator/default.nix       |    2 +-
 .../extensions/dash-to-dock/default.nix       |    2 +-
 .../extensions/dash-to-panel/default.nix      |    2 +-
 .../gnome-3/extensions/gsconnect/default.nix  |    2 +-
 .../mpris-indicator-button/default.nix        |    2 +-
 .../sound-output-device-chooser/default.nix   |    2 +-
 .../extensions/workspace-matrix/default.nix   |    2 +-
 pkgs/desktops/gnome-3/misc/gpaste/default.nix |    2 +-
 .../compilers/elm/packages/node-packages.nix  | 1774 ++++----
 pkgs/development/compilers/nim/default.nix    |    2 +-
 pkgs/development/compilers/vala/default.nix   |    2 +-
 .../libraries/audio/qm-dsp/default.nix        |    6 +-
 pkgs/development/libraries/dconf/default.nix  |    2 +-
 pkgs/development/libraries/fmt/default.nix    |    4 +-
 pkgs/development/libraries/gegl/4.0.nix       |    2 +-
 pkgs/development/libraries/gom/default.nix    |    2 +-
 pkgs/development/libraries/gpgme/default.nix  |    4 +-
 .../libraries/gstreamer/core/default.nix      |    2 +-
 pkgs/development/libraries/gtk/3.x.nix        |    4 +-
 .../development/libraries/kissfft/default.nix |    6 +-
 .../libraries/libhandy/default.nix            |    2 +-
 .../development/libraries/libjcat/default.nix |    2 +-
 .../libraries/libmanette/default.nix          |    2 +-
 .../libraries/libmodulemd/default.nix         |    6 +-
 .../libraries/libnotify/default.nix           |    2 +-
 .../libraries/malcontent/default.nix          |    4 +-
 .../libraries/pipewire/default.nix            |    2 +-
 pkgs/development/libraries/tevent/default.nix |    2 +-
 .../libraries/tracker-miners/default.nix      |    2 +-
 .../development/libraries/tracker/default.nix |    2 +-
 .../libraries/webkitgtk/default.nix           |    2 +-
 .../misc/google-clasp/node-packages.nix       |  320 +-
 .../node-packages/node-packages.nix           | 3650 ++++++++---------
 .../python-modules/gst-python/default.nix     |    2 +-
 .../python-modules/papis/default.nix          |    2 +-
 .../python-modules/pyatspi/default.nix        |    2 +-
 .../python-modules/pygobject/3.nix            |    2 +-
 .../tools/build-managers/meson/default.nix    |    2 +-
 pkgs/development/tools/glade/default.nix      |    2 +-
 .../tools/profiling/sysprof/default.nix       |    4 +-
 .../web/remarkjs/node-packages.nix            |  388 +-
 pkgs/games/ultrastardx/default.nix            |    2 +-
 .../node-packages-generated.nix               |  128 +-
 pkgs/misc/base16-builder/supplement.nix       |   76 +-
 pkgs/os-specific/linux/udisks/2-default.nix   |    2 +-
 pkgs/os-specific/linux/wpa_supplicant/gui.nix |    2 +-
 .../node-packages.nix                         |  578 +--
 .../matrix-appservice-slack/node-packages.nix |  530 +--
 .../cryptpad/node-packages-generated.nix      |   74 +-
 pkgs/tools/filesystems/davfs2/default.nix     |    2 +-
 pkgs/tools/graphics/gmic/default.nix          |    2 +-
 pkgs/tools/graphics/netpbm/default.nix        |    2 +-
 pkgs/tools/graphics/shotgun/default.nix       |    2 +-
 .../networking/airfield/node-packages.nix     |   62 +-
 pkgs/tools/networking/i2pd/default.nix        |    2 +-
 .../nixui/node-packages.nix                   |    2 +-
 pkgs/tools/security/fprintd/default.nix       |    6 +-
 pkgs/tools/text/gtranslator/default.nix       |    2 +-
 87 files changed, 4639 insertions(+), 4639 deletions(-)

[nixlore: this patch is 2078086 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/audio/lingot/default.nix b/pkgs/applications/audio/lingot/default.nix
diff --git a/pkgs/applications/audio/lsp-plugins/default.nix b/pkgs/applications/audio/lsp-plugins/default.nix
diff --git a/pkgs/applications/editors/gnome-builder/default.nix b/pkgs/applications/editors/gnome-builder/default.nix
diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
diff --git a/pkgs/applications/misc/almanah/default.nix b/pkgs/applications/misc/almanah/default.nix
diff --git a/pkgs/applications/networking/cluster/spacegun/node-packages.nix b/pkgs/applications/networking/cluster/spacegun/node-packages.nix
diff --git a/pkgs/applications/networking/instant-messengers/matrix-recorder/node-packages.nix b/pkgs/applications/networking/instant-messengers/matrix-recorder/node-packages.nix
diff --git a/pkgs/applications/networking/instant-messengers/telepathy/mission-control/default.nix b/pkgs/applications/networking/instant-messengers/telepathy/mission-control/default.nix
diff --git a/pkgs/applications/networking/modem-manager-gui/default.nix b/pkgs/applications/networking/modem-manager-gui/default.nix
diff --git a/pkgs/applications/office/scribus/unstable.nix b/pkgs/applications/office/scribus/unstable.nix
diff --git a/pkgs/applications/science/machine-learning/shogun/default.nix b/pkgs/applications/science/machine-learning/shogun/default.nix
diff --git a/pkgs/applications/version-management/sourcehut/builds.nix b/pkgs/applications/version-management/sourcehut/builds.nix
diff --git a/pkgs/applications/version-management/sourcehut/core.nix b/pkgs/applications/version-management/sourcehut/core.nix
diff --git a/pkgs/applications/version-management/sourcehut/dispatch.nix b/pkgs/applications/version-management/sourcehut/dispatch.nix
diff --git a/pkgs/applications/version-management/sourcehut/git.nix b/pkgs/applications/version-management/sourcehut/git.nix
diff --git a/pkgs/applications/version-management/sourcehut/hg.nix b/pkgs/applications/version-management/sourcehut/hg.nix
diff --git a/pkgs/applications/version-management/sourcehut/lists.nix b/pkgs/applications/version-management/sourcehut/lists.nix
diff --git a/pkgs/applications/version-management/sourcehut/man.nix b/pkgs/applications/version-management/sourcehut/man.nix
diff --git a/pkgs/applications/version-management/sourcehut/meta.nix b/pkgs/applications/version-management/sourcehut/meta.nix
diff --git a/pkgs/applications/version-management/sourcehut/paste.nix b/pkgs/applications/version-management/sourcehut/paste.nix
diff --git a/pkgs/applications/version-management/sourcehut/scm.nix b/pkgs/applications/version-management/sourcehut/scm.nix
diff --git a/pkgs/applications/version-management/sourcehut/todo.nix b/pkgs/applications/version-management/sourcehut/todo.nix
diff --git a/pkgs/data/fonts/joypixels/default.nix b/pkgs/data/fonts/joypixels/default.nix
diff --git a/pkgs/desktops/deepin/go-gir-generator/default.nix b/pkgs/desktops/deepin/go-gir-generator/default.nix
diff --git a/pkgs/desktops/gnome-3/apps/gnome-clocks/default.nix b/pkgs/desktops/gnome-3/apps/gnome-clocks/default.nix
diff --git a/pkgs/desktops/gnome-3/apps/gnome-logs/default.nix b/pkgs/desktops/gnome-3/apps/gnome-logs/default.nix
diff --git a/pkgs/desktops/gnome-3/core/gnome-shell/default.nix b/pkgs/desktops/gnome-3/core/gnome-shell/default.nix
diff --git a/pkgs/desktops/gnome-3/core/simple-scan/default.nix b/pkgs/desktops/gnome-3/core/simple-scan/default.nix
diff --git a/pkgs/desktops/gnome-3/extensions/appindicator/default.nix b/pkgs/desktops/gnome-3/extensions/appindicator/default.nix
diff --git a/pkgs/desktops/gnome-3/extensions/dash-to-dock/default.nix b/pkgs/desktops/gnome-3/extensions/dash-to-dock/default.nix
diff --git a/pkgs/desktops/gnome-3/extensions/dash-to-panel/default.nix b/pkgs/desktops/gnome-3/extensions/dash-to-panel/default.nix
diff --git a/pkgs/desktops/gnome-3/extensions/gsconnect/default.nix b/pkgs/desktops/gnome-3/extensions/gsconnect/default.nix
diff --git a/pkgs/desktops/gnome-3/extensions/mpris-indicator-button/default.nix b/pkgs/desktops/gnome-3/extensions/mpris-indicator-button/default.nix
diff --git a/pkgs/desktops/gnome-3/extensions/sound-output-device-chooser/default.nix b/pkgs/desktops/gnome-3/extensions/sound-output-device-chooser/default.nix
diff --git a/pkgs/desktops/gnome-3/extensions/workspace-matrix/default.nix b/pkgs/desktops/gnome-3/extensions/workspace-matrix/default.nix
diff --git a/pkgs/desktops/gnome-3/misc/gpaste/default.nix b/pkgs/desktops/gnome-3/misc/gpaste/default.nix
diff --git a/pkgs/development/compilers/elm/packages/node-packages.nix b/pkgs/development/compilers/elm/packages/node-packages.nix
diff --git a/pkgs/development/compilers/nim/default.nix b/pkgs/development/compilers/nim/default.nix
diff --git a/pkgs/development/compilers/vala/default.nix b/pkgs/development/compilers/vala/default.nix
diff --git a/pkgs/development/libraries/audio/qm-dsp/default.nix b/pkgs/development/libraries/audio/qm-dsp/default.nix
diff --git a/pkgs/development/libraries/dconf/default.nix b/pkgs/development/libraries/dconf/default.nix
diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
diff --git a/pkgs/development/libraries/gegl/4.0.nix b/pkgs/development/libraries/gegl/4.0.nix
diff --git a/pkgs/development/libraries/gom/default.nix b/pkgs/development/libraries/gom/default.nix
diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
diff --git a/pkgs/development/libraries/gstreamer/core/default.nix b/pkgs/development/libraries/gstreamer/core/default.nix
diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
diff --git a/pkgs/development/libraries/kissfft/default.nix b/pkgs/development/libraries/kissfft/default.nix
diff --git a/pkgs/development/libraries/libhandy/default.nix b/pkgs/development/libraries/libhandy/default.nix
diff --git a/pkgs/development/libraries/libjcat/default.nix b/pkgs/development/libraries/libjcat/default.nix
diff --git a/pkgs/development/libraries/libmanette/default.nix b/pkgs/development/libraries/libmanette/default.nix
diff --git a/pkgs/development/libraries/libmodulemd/default.nix b/pkgs/development/libraries/libmodulemd/default.nix
diff --git a/pkgs/development/libraries/libnotify/default.nix b/pkgs/development/libraries/libnotify/default.nix
diff --git a/pkgs/development/libraries/malcontent/default.nix b/pkgs/development/libraries/malcontent/default.nix
diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
diff --git a/pkgs/development/libraries/tevent/default.nix b/pkgs/development/libraries/tevent/default.nix
diff --git a/pkgs/development/libraries/tracker-miners/default.nix b/pkgs/development/libraries/tracker-miners/default.nix
diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
diff --git a/pkgs/development/misc/google-clasp/node-packages.nix b/pkgs/development/misc/google-clasp/node-packages.nix
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
diff --git a/pkgs/development/python-modules/papis/default.nix b/pkgs/development/python-modules/papis/default.nix
diff --git a/pkgs/development/python-modules/pyatspi/default.nix b/pkgs/development/python-modules/pyatspi/default.nix
diff --git a/pkgs/development/python-modules/pygobject/3.nix b/pkgs/development/python-modules/pygobject/3.nix
diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
diff --git a/pkgs/development/tools/glade/default.nix b/pkgs/development/tools/glade/default.nix
diff --git a/pkgs/development/tools/profiling/sysprof/default.nix b/pkgs/development/tools/profiling/sysprof/default.nix
diff --git a/pkgs/development/web/remarkjs/node-packages.nix b/pkgs/development/web/remarkjs/node-packages.nix
diff --git a/pkgs/games/ultrastardx/default.nix b/pkgs/games/ultrastardx/default.nix
diff --git a/pkgs/misc/base16-builder/node-packages-generated.nix b/pkgs/misc/base16-builder/node-packages-generated.nix
diff --git a/pkgs/misc/base16-builder/supplement.nix b/pkgs/misc/base16-builder/supplement.nix
diff --git a/pkgs/os-specific/linux/udisks/2-default.nix b/pkgs/os-specific/linux/udisks/2-default.nix
diff --git a/pkgs/os-specific/linux/wpa_supplicant/gui.nix b/pkgs/os-specific/linux/wpa_supplicant/gui.nix
diff --git a/pkgs/servers/matrix-appservice-discord/node-packages.nix b/pkgs/servers/matrix-appservice-discord/node-packages.nix
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/node-packages.nix b/pkgs/servers/matrix-synapse/matrix-appservice-slack/node-packages.nix
diff --git a/pkgs/servers/web-apps/cryptpad/node-packages-generated.nix b/pkgs/servers/web-apps/cryptpad/node-packages-generated.nix
diff --git a/pkgs/tools/filesystems/davfs2/default.nix b/pkgs/tools/filesystems/davfs2/default.nix
diff --git a/pkgs/tools/graphics/gmic/default.nix b/pkgs/tools/graphics/gmic/default.nix
diff --git a/pkgs/tools/graphics/netpbm/default.nix b/pkgs/tools/graphics/netpbm/default.nix
diff --git a/pkgs/tools/graphics/shotgun/default.nix b/pkgs/tools/graphics/shotgun/default.nix
diff --git a/pkgs/tools/networking/airfield/node-packages.nix b/pkgs/tools/networking/airfield/node-packages.nix
diff --git a/pkgs/tools/networking/i2pd/default.nix b/pkgs/tools/networking/i2pd/default.nix
diff --git a/pkgs/tools/package-management/nixui/node-packages.nix b/pkgs/tools/package-management/nixui/node-packages.nix
diff --git a/pkgs/tools/security/fprintd/default.nix b/pkgs/tools/security/fprintd/default.nix
diff --git a/pkgs/tools/text/gtranslator/default.nix b/pkgs/tools/text/gtranslator/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/a9a07bc0d79f20bf8df8cfe0387ef36d21dbd6e9.patch
