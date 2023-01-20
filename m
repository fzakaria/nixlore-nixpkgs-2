From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] Fix evaluation from previous automatic migration
Date: Fri, 20 Jan 2023 21:44:48 +0000
Message-ID: <211832.patch.5727203f8f53@nixpkgs.nixlore.dev>
In-Reply-To: <211832@nixpkgs.nixlore.dev>
References: <211832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211832/commits/5727203f8f534915eb4ed834d09942b4b1b0c37e
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with nix-env -qaf .

The res -> super changes are necessary because res points to the result
of the current overlay, but some of the packages were moved to the
previous overlay, which can be accessed with super. This is a
fundamental problem to be fixed, see https://github.com/NixOS/nixpkgs/pull/55061
and related issues

The schleuder change is necessary because the ./default.nix file
referenced ./., but there's also another package in ./bin. The tool
couldn't move the gemfiles in ./. because

The schleuder change is necessary because the tool isn't smart enough
and this is a special case of the default.nix reading gemfiles from a
./. reference and there being both schleuder in
pkgs/tools/security/schleuder and schleuder-cli in
pkgs/tools/security/schleuder/cli
---
 .../kernel/make-initrd-ng/Cargo.toml          |   10 -
 .../kernel/make-initrd-ng/README.md           |   79 -
 .../kernel/make-initrd-ng/src/main.rs         |  233 -
 .../scripts/list-archive-two-levels-versions  |   62 -
 .../scripts/list-directory-versions           |   69 -
 pkgs/common-updater/scripts/list-git-tags     |   59 -
 pkgs/common-updater/scripts/mark-broken       |  104 -
 .../scripts/update-source-version             |  273 --
 pkgs/servers/mastodon/gemset.nix              | 3103 -------------
 .../monitoring/karma/generate-dependencies.sh |   30 -
 pkgs/servers/monitoring/karma/package.json    |  138 -
 pkgs/servers/monitoring/uptime-kuma/.npmrc    |    1 -
 .../monitoring/uptime-kuma/package.json       |  178 -
 pkgs/tools/misc/anystyle-cli/Gemfile          |   37 -
 pkgs/tools/misc/anystyle-cli/Gemfile.lock     |   99 -
 pkgs/tools/misc/anystyle-cli/anystyle.gemspec |   52 -
 pkgs/tools/misc/fx_cast/package-lock.json     | 3950 -----------------
 pkgs/tools/misc/fx_cast/package.json          |   37 -
 pkgs/tools/security/schleuder/Gemfile         |    3 -
 pkgs/tools/security/schleuder/Gemfile.lock    |   86 -
 pkgs/tools/security/schleuder/gemset.nix      |  316 --
 pkgs/top-level/all-packages.nix               |   14 +-
 pkgs/unit/an/anystyle-cli/Gemfile             |   37 +
 pkgs/unit/an/anystyle-cli/Gemfile.lock        |   99 +
 pkgs/unit/an/anystyle-cli/anystyle.gemspec    |   52 +
 .../scripts/list-archive-two-levels-versions  |   62 +
 .../scripts/list-directory-versions           |   69 +
 .../scripts/list-git-tags                     |   59 +
 .../scripts/mark-broken                       |  104 +
 .../scripts/update-source-version             |  273 ++
 pkgs/unit/fx/fx_cast_bridge/package-lock.json | 3950 +++++++++++++++++
 pkgs/unit/fx/fx_cast_bridge/package.json      |   37 +
 pkgs/unit/ka/karma/generate-dependencies.sh   |   30 +
 pkgs/unit/ka/karma/package.json               |  138 +
 .../make-initrd-ng/Cargo.toml                 |   10 +
 .../makeInitrdNGTool/make-initrd-ng/README.md |   79 +
 .../make-initrd-ng/src/main.rs                |  233 +
 pkgs/unit/ma/mastodon/gemset.nix              | 3103 +++++++++++++
 pkgs/unit/sc/schleuder/Gemfile                |    3 +
 pkgs/unit/sc/schleuder/Gemfile.lock           |   86 +
 pkgs/unit/sc/schleuder/gemset.nix             |  316 ++
 pkgs/unit/up/uptime-kuma/.npmrc               |    1 +
 pkgs/unit/up/uptime-kuma/package.json         |  178 +
 43 files changed, 8926 insertions(+), 8926 deletions(-)
 delete mode 100644 pkgs/build-support/kernel/make-initrd-ng/Cargo.toml
 delete mode 100644 pkgs/build-support/kernel/make-initrd-ng/README.md
 delete mode 100644 pkgs/build-support/kernel/make-initrd-ng/src/main.rs
 delete mode 100755 pkgs/common-updater/scripts/list-archive-two-levels-versions
 delete mode 100755 pkgs/common-updater/scripts/list-directory-versions
 delete mode 100755 pkgs/common-updater/scripts/list-git-tags
 delete mode 100755 pkgs/common-updater/scripts/mark-broken
 delete mode 100755 pkgs/common-updater/scripts/update-source-version
 delete mode 100644 pkgs/servers/mastodon/gemset.nix
 delete mode 100755 pkgs/servers/monitoring/karma/generate-dependencies.sh
 delete mode 100644 pkgs/servers/monitoring/karma/package.json
 delete mode 100644 pkgs/servers/monitoring/uptime-kuma/.npmrc
 delete mode 100644 pkgs/servers/monitoring/uptime-kuma/package.json
 delete mode 100644 pkgs/tools/misc/anystyle-cli/Gemfile
 delete mode 100644 pkgs/tools/misc/anystyle-cli/Gemfile.lock
 delete mode 100644 pkgs/tools/misc/anystyle-cli/anystyle.gemspec
 delete mode 100644 pkgs/tools/misc/fx_cast/package-lock.json
 delete mode 100644 pkgs/tools/misc/fx_cast/package.json
 delete mode 100644 pkgs/tools/security/schleuder/Gemfile
 delete mode 100644 pkgs/tools/security/schleuder/Gemfile.lock
 delete mode 100644 pkgs/tools/security/schleuder/gemset.nix
 create mode 100644 pkgs/unit/an/anystyle-cli/Gemfile
 create mode 100644 pkgs/unit/an/anystyle-cli/Gemfile.lock
 create mode 100644 pkgs/unit/an/anystyle-cli/anystyle.gemspec
 create mode 100755 pkgs/unit/co/common-updater-scripts/scripts/list-archive-two-levels-versions
 create mode 100755 pkgs/unit/co/common-updater-scripts/scripts/list-directory-versions
 create mode 100755 pkgs/unit/co/common-updater-scripts/scripts/list-git-tags
 create mode 100755 pkgs/unit/co/common-updater-scripts/scripts/mark-broken
 create mode 100755 pkgs/unit/co/common-updater-scripts/scripts/update-source-version
 create mode 100644 pkgs/unit/fx/fx_cast_bridge/package-lock.json
 create mode 100644 pkgs/unit/fx/fx_cast_bridge/package.json
 create mode 100755 pkgs/unit/ka/karma/generate-dependencies.sh
 create mode 100644 pkgs/unit/ka/karma/package.json
 create mode 100644 pkgs/unit/ma/makeInitrdNGTool/make-initrd-ng/Cargo.toml
 create mode 100644 pkgs/unit/ma/makeInitrdNGTool/make-initrd-ng/README.md
 create mode 100644 pkgs/unit/ma/makeInitrdNGTool/make-initrd-ng/src/main.rs
 create mode 100644 pkgs/unit/ma/mastodon/gemset.nix
 create mode 100644 pkgs/unit/sc/schleuder/Gemfile
 create mode 100644 pkgs/unit/sc/schleuder/Gemfile.lock
 create mode 100644 pkgs/unit/sc/schleuder/gemset.nix
 create mode 100644 pkgs/unit/up/uptime-kuma/.npmrc
 create mode 100644 pkgs/unit/up/uptime-kuma/package.json

[nixlore: this patch is 670143 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/build-support/kernel/make-initrd-ng/Cargo.toml b/pkgs/build-support/kernel/make-initrd-ng/Cargo.toml
diff --git a/pkgs/build-support/kernel/make-initrd-ng/README.md b/pkgs/build-support/kernel/make-initrd-ng/README.md
diff --git a/pkgs/build-support/kernel/make-initrd-ng/src/main.rs b/pkgs/build-support/kernel/make-initrd-ng/src/main.rs
diff --git a/pkgs/common-updater/scripts/list-archive-two-levels-versions b/pkgs/common-updater/scripts/list-archive-two-levels-versions
diff --git a/pkgs/common-updater/scripts/list-directory-versions b/pkgs/common-updater/scripts/list-directory-versions
diff --git a/pkgs/common-updater/scripts/list-git-tags b/pkgs/common-updater/scripts/list-git-tags
diff --git a/pkgs/common-updater/scripts/mark-broken b/pkgs/common-updater/scripts/mark-broken
diff --git a/pkgs/common-updater/scripts/update-source-version b/pkgs/common-updater/scripts/update-source-version
diff --git a/pkgs/servers/mastodon/gemset.nix b/pkgs/servers/mastodon/gemset.nix
diff --git a/pkgs/servers/monitoring/karma/generate-dependencies.sh b/pkgs/servers/monitoring/karma/generate-dependencies.sh
diff --git a/pkgs/servers/monitoring/karma/package.json b/pkgs/servers/monitoring/karma/package.json
diff --git a/pkgs/servers/monitoring/uptime-kuma/.npmrc b/pkgs/servers/monitoring/uptime-kuma/.npmrc
diff --git a/pkgs/servers/monitoring/uptime-kuma/package.json b/pkgs/servers/monitoring/uptime-kuma/package.json
diff --git a/pkgs/tools/misc/anystyle-cli/Gemfile b/pkgs/tools/misc/anystyle-cli/Gemfile
diff --git a/pkgs/tools/misc/anystyle-cli/Gemfile.lock b/pkgs/tools/misc/anystyle-cli/Gemfile.lock
diff --git a/pkgs/tools/misc/anystyle-cli/anystyle.gemspec b/pkgs/tools/misc/anystyle-cli/anystyle.gemspec
diff --git a/pkgs/tools/misc/fx_cast/package-lock.json b/pkgs/tools/misc/fx_cast/package-lock.json
diff --git a/pkgs/tools/misc/fx_cast/package.json b/pkgs/tools/misc/fx_cast/package.json
diff --git a/pkgs/tools/security/schleuder/Gemfile b/pkgs/tools/security/schleuder/Gemfile
diff --git a/pkgs/tools/security/schleuder/Gemfile.lock b/pkgs/tools/security/schleuder/Gemfile.lock
diff --git a/pkgs/tools/security/schleuder/gemset.nix b/pkgs/tools/security/schleuder/gemset.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
diff --git a/pkgs/unit/an/anystyle-cli/Gemfile b/pkgs/unit/an/anystyle-cli/Gemfile
diff --git a/pkgs/unit/an/anystyle-cli/Gemfile.lock b/pkgs/unit/an/anystyle-cli/Gemfile.lock
diff --git a/pkgs/unit/an/anystyle-cli/anystyle.gemspec b/pkgs/unit/an/anystyle-cli/anystyle.gemspec
diff --git a/pkgs/unit/co/common-updater-scripts/scripts/list-archive-two-levels-versions b/pkgs/unit/co/common-updater-scripts/scripts/list-archive-two-levels-versions
diff --git a/pkgs/unit/co/common-updater-scripts/scripts/list-directory-versions b/pkgs/unit/co/common-updater-scripts/scripts/list-directory-versions
diff --git a/pkgs/unit/co/common-updater-scripts/scripts/list-git-tags b/pkgs/unit/co/common-updater-scripts/scripts/list-git-tags
diff --git a/pkgs/unit/co/common-updater-scripts/scripts/mark-broken b/pkgs/unit/co/common-updater-scripts/scripts/mark-broken
diff --git a/pkgs/unit/co/common-updater-scripts/scripts/update-source-version b/pkgs/unit/co/common-updater-scripts/scripts/update-source-version
diff --git a/pkgs/unit/fx/fx_cast_bridge/package-lock.json b/pkgs/unit/fx/fx_cast_bridge/package-lock.json
diff --git a/pkgs/unit/fx/fx_cast_bridge/package.json b/pkgs/unit/fx/fx_cast_bridge/package.json
diff --git a/pkgs/unit/ka/karma/generate-dependencies.sh b/pkgs/unit/ka/karma/generate-dependencies.sh
diff --git a/pkgs/unit/ka/karma/package.json b/pkgs/unit/ka/karma/package.json
diff --git a/pkgs/unit/ma/makeInitrdNGTool/make-initrd-ng/Cargo.toml b/pkgs/unit/ma/makeInitrdNGTool/make-initrd-ng/Cargo.toml
diff --git a/pkgs/unit/ma/makeInitrdNGTool/make-initrd-ng/README.md b/pkgs/unit/ma/makeInitrdNGTool/make-initrd-ng/README.md
diff --git a/pkgs/unit/ma/makeInitrdNGTool/make-initrd-ng/src/main.rs b/pkgs/unit/ma/makeInitrdNGTool/make-initrd-ng/src/main.rs
diff --git a/pkgs/unit/ma/mastodon/gemset.nix b/pkgs/unit/ma/mastodon/gemset.nix
diff --git a/pkgs/unit/sc/schleuder/Gemfile b/pkgs/unit/sc/schleuder/Gemfile
diff --git a/pkgs/unit/sc/schleuder/Gemfile.lock b/pkgs/unit/sc/schleuder/Gemfile.lock
diff --git a/pkgs/unit/sc/schleuder/gemset.nix b/pkgs/unit/sc/schleuder/gemset.nix
diff --git a/pkgs/unit/up/uptime-kuma/.npmrc b/pkgs/unit/up/uptime-kuma/.npmrc
diff --git a/pkgs/unit/up/uptime-kuma/package.json b/pkgs/unit/up/uptime-kuma/package.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/5727203f8f534915eb4ed834d09942b4b1b0c37e.patch
