From: "GenericNerdyUsername" <genericnerdyusername@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jetbrains.*: overhaul, add source builds for pycharm and idea
Date: Fri, 06 Oct 2023 12:47:16 +0000
Message-ID: <259373.patch.3b53d2b1378e@nixpkgs.nixlore.dev>
In-Reply-To: <259373@nixpkgs.nixlore.dev>
References: <259373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259373/commits/3b53d2b1378e9c9a6aea1b9137f51bc69bc45184
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jetbrains/JetbrainsRemoteDev.patch        |   17 -
 .../editors/jetbrains/bin/darwin.nix          |   40 +
 .../editors/jetbrains/bin/ides.json           |  172 +
 .../editors/jetbrains/bin/linux.nix           |  128 +
 .../editors/jetbrains/bin/update_bin.py       |  131 +
 .../editors/jetbrains/bin/versions.json       |  494 ++
 .../applications/editors/jetbrains/darwin.nix |   40 -
 .../editors/jetbrains/default.nix             |  704 +-
 pkgs/applications/editors/jetbrains/linux.nix |  144 -
 .../patches/jetbrains-remote-dev.patch        |   17 +
 .../jetbrains/patches/kotlinc-path.patch      |   23 +
 .../jetbrains/patches/libdbm-headers.patch    |   52 +
 .../jetbrains/patches/no-download.patch       |  128 +
 .../jetbrains/patches/pycharm-build-fix.patch |   41 +
 .../editors/jetbrains/plugins/default.nix     |    2 +-
 .../editors/jetbrains/plugins/tests.nix       |    2 +
 .../jetbrains/plugins/update_plugins.py       |    2 +-
 pkgs/applications/editors/jetbrains/readme.md |   65 +
 .../jetbrains/source/brokenPlugins.json       |    1 +
 .../editors/jetbrains/source/build.nix        |  264 +
 .../editors/jetbrains/source/build_maven.py   |   94 +
 .../editors/jetbrains/source/default.nix      |   21 +
 .../source/idea_maven_artefacts.json          | 7107 +++++++++++++++++
 .../editors/jetbrains/update_ides.py          |  131 -
 .../editors/jetbrains/versions.json           |  494 --
 .../compilers/jetbrains-jdk/default.nix       |    2 -
 26 files changed, 8959 insertions(+), 1357 deletions(-)
 delete mode 100644 pkgs/applications/editors/jetbrains/JetbrainsRemoteDev.patch
 create mode 100644 pkgs/applications/editors/jetbrains/bin/darwin.nix
 create mode 100644 pkgs/applications/editors/jetbrains/bin/ides.json
 create mode 100644 pkgs/applications/editors/jetbrains/bin/linux.nix
 create mode 100755 pkgs/applications/editors/jetbrains/bin/update_bin.py
 create mode 100644 pkgs/applications/editors/jetbrains/bin/versions.json
 delete mode 100644 pkgs/applications/editors/jetbrains/darwin.nix
 delete mode 100644 pkgs/applications/editors/jetbrains/linux.nix
 create mode 100644 pkgs/applications/editors/jetbrains/patches/jetbrains-remote-dev.patch
 create mode 100644 pkgs/applications/editors/jetbrains/patches/kotlinc-path.patch
 create mode 100644 pkgs/applications/editors/jetbrains/patches/libdbm-headers.patch
 create mode 100644 pkgs/applications/editors/jetbrains/patches/no-download.patch
 create mode 100644 pkgs/applications/editors/jetbrains/patches/pycharm-build-fix.patch
 create mode 100644 pkgs/applications/editors/jetbrains/readme.md
 create mode 100644 pkgs/applications/editors/jetbrains/source/brokenPlugins.json
 create mode 100644 pkgs/applications/editors/jetbrains/source/build.nix
 create mode 100755 pkgs/applications/editors/jetbrains/source/build_maven.py
 create mode 100644 pkgs/applications/editors/jetbrains/source/default.nix
 create mode 100644 pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json
 delete mode 100755 pkgs/applications/editors/jetbrains/update_ides.py
 delete mode 100644 pkgs/applications/editors/jetbrains/versions.json

[nixlore: this patch is 2264102 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/jetbrains/JetbrainsRemoteDev.patch b/pkgs/applications/editors/jetbrains/JetbrainsRemoteDev.patch
diff --git a/pkgs/applications/editors/jetbrains/bin/darwin.nix b/pkgs/applications/editors/jetbrains/bin/darwin.nix
diff --git a/pkgs/applications/editors/jetbrains/bin/ides.json b/pkgs/applications/editors/jetbrains/bin/ides.json
diff --git a/pkgs/applications/editors/jetbrains/bin/linux.nix b/pkgs/applications/editors/jetbrains/bin/linux.nix
diff --git a/pkgs/applications/editors/jetbrains/bin/update_bin.py b/pkgs/applications/editors/jetbrains/bin/update_bin.py
diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
diff --git a/pkgs/applications/editors/jetbrains/darwin.nix b/pkgs/applications/editors/jetbrains/darwin.nix
diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
diff --git a/pkgs/applications/editors/jetbrains/linux.nix b/pkgs/applications/editors/jetbrains/linux.nix
diff --git a/pkgs/applications/editors/jetbrains/patches/jetbrains-remote-dev.patch b/pkgs/applications/editors/jetbrains/patches/jetbrains-remote-dev.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/kotlinc-path.patch b/pkgs/applications/editors/jetbrains/patches/kotlinc-path.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/libdbm-headers.patch b/pkgs/applications/editors/jetbrains/patches/libdbm-headers.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/no-download.patch b/pkgs/applications/editors/jetbrains/patches/no-download.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/pycharm-build-fix.patch b/pkgs/applications/editors/jetbrains/patches/pycharm-build-fix.patch
diff --git a/pkgs/applications/editors/jetbrains/plugins/default.nix b/pkgs/applications/editors/jetbrains/plugins/default.nix
diff --git a/pkgs/applications/editors/jetbrains/plugins/tests.nix b/pkgs/applications/editors/jetbrains/plugins/tests.nix
diff --git a/pkgs/applications/editors/jetbrains/plugins/update_plugins.py b/pkgs/applications/editors/jetbrains/plugins/update_plugins.py
diff --git a/pkgs/applications/editors/jetbrains/readme.md b/pkgs/applications/editors/jetbrains/readme.md
diff --git a/pkgs/applications/editors/jetbrains/source/brokenPlugins.json b/pkgs/applications/editors/jetbrains/source/brokenPlugins.json
diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
diff --git a/pkgs/applications/editors/jetbrains/source/build_maven.py b/pkgs/applications/editors/jetbrains/source/build_maven.py
diff --git a/pkgs/applications/editors/jetbrains/source/default.nix b/pkgs/applications/editors/jetbrains/source/default.nix
diff --git a/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json b/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json
diff --git a/pkgs/applications/editors/jetbrains/update_ides.py b/pkgs/applications/editors/jetbrains/update_ides.py
diff --git a/pkgs/applications/editors/jetbrains/versions.json b/pkgs/applications/editors/jetbrains/versions.json
diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/3b53d2b1378e9c9a6aea1b9137f51bc69bc45184.patch
