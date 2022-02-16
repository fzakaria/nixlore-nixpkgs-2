From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Move misc/vim-plugins to applications/editors/vim/plugins
Date: Wed, 16 Feb 2022 15:00:16 +0000
Message-ID: <160336.patch.3f19fc37a355@nixpkgs.nixlore.dev>
In-Reply-To: <160336@nixpkgs.nixlore.dev>
References: <160336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160336/commits/3f19fc37a3557d31b242b220b52c7a1358572f57
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../submitting-changes.chapter.md             |     2 +-
 doc/languages-frameworks/vim.section.md       |     8 +-
 maintainers/scripts/pluginupdate.py           |     2 +-
 .../editors/vim/plugins/aliases.nix           |   143 +
 .../editors/vim/plugins/build-vim-plugin.nix  |    52 +
 .../editors/vim/plugins/default.nix           |    47 +
 .../editors/vim/plugins/deprecated.json       |    42 +
 .../editors/vim/plugins/generated.nix         | 11967 ++++++++++++++++
 .../fix-node-paths.patch                      |    46 +
 .../markdown-preview-nvim/package.json        |    17 +
 .../editors/vim/plugins/overrides.nix         |  1131 ++
 .../plugins/patches/fruzzy/get_version.patch  |    25 +
 .../remove_duplicate_g_lens_animate.patch     |    12 +
 .../plugins/patches/sniprun/fix-paths.patch   |    36 +
 .../set_default_languagetool.patch            |    11 +
 .../editors/vim/plugins/readme.md             |     1 +
 .../editors/vim/plugins/update-shell.nix      |    15 +
 .../editors/vim/plugins/update.py             |    93 +
 .../editors/vim/plugins/vim-gen-doc-hook.sh   |    30 +
 .../editors/vim/plugins/vim-plugin-names      |   995 ++
 .../editors/vim/plugins/vim-utils.nix         |   532 +
 .../editors/vim/plugins/vim2nix/README.txt    |     3 +
 .../vim/plugins/vim2nix/addon-info.json       |     1 +
 .../vim/plugins/vim2nix/autoload/nix.vim      |   307 +
 .../node-packages/node-packages.json          |     2 +-
 .../node-packages/node-packages.nix           |     4 +-
 pkgs/misc/vim-plugins/aliases.nix             |   143 -
 pkgs/misc/vim-plugins/build-vim-plugin.nix    |    52 -
 pkgs/misc/vim-plugins/default.nix             |    47 -
 pkgs/misc/vim-plugins/deprecated.json         |    42 -
 pkgs/misc/vim-plugins/generated.nix           | 11967 ----------------
 .../fix-node-paths.patch                      |    46 -
 .../markdown-preview-nvim/package.json        |    17 -
 pkgs/misc/vim-plugins/overrides.nix           |  1131 --
 .../patches/fruzzy/get_version.patch          |    25 -
 .../remove_duplicate_g_lens_animate.patch     |    12 -
 .../patches/sniprun/fix-paths.patch           |    36 -
 .../set_default_languagetool.patch            |    11 -
 pkgs/misc/vim-plugins/readme.md               |     1 -
 pkgs/misc/vim-plugins/update-shell.nix        |    15 -
 pkgs/misc/vim-plugins/update.py               |    93 -
 pkgs/misc/vim-plugins/vim-gen-doc-hook.sh     |    30 -
 pkgs/misc/vim-plugins/vim-plugin-names        |   995 --
 pkgs/misc/vim-plugins/vim-utils.nix           |   531 -
 pkgs/misc/vim-plugins/vim2nix/README.txt      |     3 -
 pkgs/misc/vim-plugins/vim2nix/addon-info.json |     1 -
 .../misc/vim-plugins/vim2nix/autoload/nix.vim |   307 -
 pkgs/tools/nix/statix/default.nix             |     3 +-
 pkgs/tools/text/rosie/default.nix             |     5 +-
 pkgs/top-level/all-packages.nix               |     5 +-
 50 files changed, 15522 insertions(+), 15520 deletions(-)
 create mode 100644 pkgs/applications/editors/vim/plugins/aliases.nix
 create mode 100644 pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
 create mode 100644 pkgs/applications/editors/vim/plugins/default.nix
 create mode 100644 pkgs/applications/editors/vim/plugins/deprecated.json
 create mode 100644 pkgs/applications/editors/vim/plugins/generated.nix
 create mode 100644 pkgs/applications/editors/vim/plugins/markdown-preview-nvim/fix-node-paths.patch
 create mode 100644 pkgs/applications/editors/vim/plugins/markdown-preview-nvim/package.json
 create mode 100644 pkgs/applications/editors/vim/plugins/overrides.nix
 create mode 100644 pkgs/applications/editors/vim/plugins/patches/fruzzy/get_version.patch
 create mode 100644 pkgs/applications/editors/vim/plugins/patches/lens-vim/remove_duplicate_g_lens_animate.patch
 create mode 100644 pkgs/applications/editors/vim/plugins/patches/sniprun/fix-paths.patch
 create mode 100644 pkgs/applications/editors/vim/plugins/patches/vim-grammarous/set_default_languagetool.patch
 create mode 100644 pkgs/applications/editors/vim/plugins/readme.md
 create mode 100644 pkgs/applications/editors/vim/plugins/update-shell.nix
 create mode 100755 pkgs/applications/editors/vim/plugins/update.py
 create mode 100644 pkgs/applications/editors/vim/plugins/vim-gen-doc-hook.sh
 create mode 100644 pkgs/applications/editors/vim/plugins/vim-plugin-names
 create mode 100644 pkgs/applications/editors/vim/plugins/vim-utils.nix
 create mode 100644 pkgs/applications/editors/vim/plugins/vim2nix/README.txt
 create mode 100644 pkgs/applications/editors/vim/plugins/vim2nix/addon-info.json
 create mode 100644 pkgs/applications/editors/vim/plugins/vim2nix/autoload/nix.vim
 delete mode 100644 pkgs/misc/vim-plugins/aliases.nix
 delete mode 100644 pkgs/misc/vim-plugins/build-vim-plugin.nix
 delete mode 100644 pkgs/misc/vim-plugins/default.nix
 delete mode 100644 pkgs/misc/vim-plugins/deprecated.json
 delete mode 100644 pkgs/misc/vim-plugins/generated.nix
 delete mode 100644 pkgs/misc/vim-plugins/markdown-preview-nvim/fix-node-paths.patch
 delete mode 100644 pkgs/misc/vim-plugins/markdown-preview-nvim/package.json
 delete mode 100644 pkgs/misc/vim-plugins/overrides.nix
 delete mode 100644 pkgs/misc/vim-plugins/patches/fruzzy/get_version.patch
 delete mode 100644 pkgs/misc/vim-plugins/patches/lens-vim/remove_duplicate_g_lens_animate.patch
 delete mode 100644 pkgs/misc/vim-plugins/patches/sniprun/fix-paths.patch
 delete mode 100644 pkgs/misc/vim-plugins/patches/vim-grammarous/set_default_languagetool.patch
 delete mode 100644 pkgs/misc/vim-plugins/readme.md
 delete mode 100644 pkgs/misc/vim-plugins/update-shell.nix
 delete mode 100755 pkgs/misc/vim-plugins/update.py
 delete mode 100644 pkgs/misc/vim-plugins/vim-gen-doc-hook.sh
 delete mode 100644 pkgs/misc/vim-plugins/vim-plugin-names
 delete mode 100644 pkgs/misc/vim-plugins/vim-utils.nix
 delete mode 100644 pkgs/misc/vim-plugins/vim2nix/README.txt
 delete mode 100644 pkgs/misc/vim-plugins/vim2nix/addon-info.json
 delete mode 100644 pkgs/misc/vim-plugins/vim2nix/autoload/nix.vim

[nixlore: this patch is 1041610 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
diff --git a/pkgs/applications/editors/vim/plugins/aliases.nix b/pkgs/applications/editors/vim/plugins/aliases.nix
diff --git a/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix b/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
diff --git a/pkgs/applications/editors/vim/plugins/default.nix b/pkgs/applications/editors/vim/plugins/default.nix
diff --git a/pkgs/applications/editors/vim/plugins/deprecated.json b/pkgs/applications/editors/vim/plugins/deprecated.json
diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
diff --git a/pkgs/applications/editors/vim/plugins/markdown-preview-nvim/fix-node-paths.patch b/pkgs/applications/editors/vim/plugins/markdown-preview-nvim/fix-node-paths.patch
diff --git a/pkgs/applications/editors/vim/plugins/markdown-preview-nvim/package.json b/pkgs/applications/editors/vim/plugins/markdown-preview-nvim/package.json
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
diff --git a/pkgs/applications/editors/vim/plugins/patches/fruzzy/get_version.patch b/pkgs/applications/editors/vim/plugins/patches/fruzzy/get_version.patch
diff --git a/pkgs/applications/editors/vim/plugins/patches/lens-vim/remove_duplicate_g_lens_animate.patch b/pkgs/applications/editors/vim/plugins/patches/lens-vim/remove_duplicate_g_lens_animate.patch
diff --git a/pkgs/applications/editors/vim/plugins/patches/sniprun/fix-paths.patch b/pkgs/applications/editors/vim/plugins/patches/sniprun/fix-paths.patch
diff --git a/pkgs/applications/editors/vim/plugins/patches/vim-grammarous/set_default_languagetool.patch b/pkgs/applications/editors/vim/plugins/patches/vim-grammarous/set_default_languagetool.patch
diff --git a/pkgs/applications/editors/vim/plugins/readme.md b/pkgs/applications/editors/vim/plugins/readme.md
diff --git a/pkgs/applications/editors/vim/plugins/update-shell.nix b/pkgs/applications/editors/vim/plugins/update-shell.nix
diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py
diff --git a/pkgs/applications/editors/vim/plugins/vim-gen-doc-hook.sh b/pkgs/applications/editors/vim/plugins/vim-gen-doc-hook.sh
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
diff --git a/pkgs/applications/editors/vim/plugins/vim-utils.nix b/pkgs/applications/editors/vim/plugins/vim-utils.nix
diff --git a/pkgs/applications/editors/vim/plugins/vim2nix/README.txt b/pkgs/applications/editors/vim/plugins/vim2nix/README.txt
diff --git a/pkgs/applications/editors/vim/plugins/vim2nix/addon-info.json b/pkgs/applications/editors/vim/plugins/vim2nix/addon-info.json
diff --git a/pkgs/applications/editors/vim/plugins/vim2nix/autoload/nix.vim b/pkgs/applications/editors/vim/plugins/vim2nix/autoload/nix.vim
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/misc/vim-plugins/aliases.nix b/pkgs/misc/vim-plugins/aliases.nix
diff --git a/pkgs/misc/vim-plugins/build-vim-plugin.nix b/pkgs/misc/vim-plugins/build-vim-plugin.nix
diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
diff --git a/pkgs/misc/vim-plugins/deprecated.json b/pkgs/misc/vim-plugins/deprecated.json
diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
diff --git a/pkgs/misc/vim-plugins/markdown-preview-nvim/fix-node-paths.patch b/pkgs/misc/vim-plugins/markdown-preview-nvim/fix-node-paths.patch
diff --git a/pkgs/misc/vim-plugins/markdown-preview-nvim/package.json b/pkgs/misc/vim-plugins/markdown-preview-nvim/package.json
diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
diff --git a/pkgs/misc/vim-plugins/patches/fruzzy/get_version.patch b/pkgs/misc/vim-plugins/patches/fruzzy/get_version.patch
diff --git a/pkgs/misc/vim-plugins/patches/lens-vim/remove_duplicate_g_lens_animate.patch b/pkgs/misc/vim-plugins/patches/lens-vim/remove_duplicate_g_lens_animate.patch
diff --git a/pkgs/misc/vim-plugins/patches/sniprun/fix-paths.patch b/pkgs/misc/vim-plugins/patches/sniprun/fix-paths.patch
diff --git a/pkgs/misc/vim-plugins/patches/vim-grammarous/set_default_languagetool.patch b/pkgs/misc/vim-plugins/patches/vim-grammarous/set_default_languagetool.patch
diff --git a/pkgs/misc/vim-plugins/readme.md b/pkgs/misc/vim-plugins/readme.md
diff --git a/pkgs/misc/vim-plugins/update-shell.nix b/pkgs/misc/vim-plugins/update-shell.nix
diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
diff --git a/pkgs/misc/vim-plugins/vim-gen-doc-hook.sh b/pkgs/misc/vim-plugins/vim-gen-doc-hook.sh
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
diff --git a/pkgs/misc/vim-plugins/vim-utils.nix b/pkgs/misc/vim-plugins/vim-utils.nix
diff --git a/pkgs/misc/vim-plugins/vim2nix/README.txt b/pkgs/misc/vim-plugins/vim2nix/README.txt
diff --git a/pkgs/misc/vim-plugins/vim2nix/addon-info.json b/pkgs/misc/vim-plugins/vim2nix/addon-info.json
diff --git a/pkgs/misc/vim-plugins/vim2nix/autoload/nix.vim b/pkgs/misc/vim-plugins/vim2nix/autoload/nix.vim
diff --git a/pkgs/tools/nix/statix/default.nix b/pkgs/tools/nix/statix/default.nix
diff --git a/pkgs/tools/text/rosie/default.nix b/pkgs/tools/text/rosie/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/3f19fc37a3557d31b242b220b52c7a1358572f57.patch
