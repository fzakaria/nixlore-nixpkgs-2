From: =?utf-8?q?Milan_P=C3=A4ssler?= <milan@petabyte.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: codimd: 1.6.0 -> 1.7.0, rename to hedgedoc
Date: Thu, 03 Dec 2020 15:43:22 +0000
Message-ID: <105800.patch.2b9edbfbfc6f@nixpkgs.nixlore.dev>
In-Reply-To: <105800@nixpkgs.nixlore.dev>
References: <105800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105800/commits/2b9edbfbfc6fa6ff1d7fa8262e03c6d1944d678d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                |     2 +-
 nixos/modules/services/web-apps/codimd.nix   |   962 --
 nixos/modules/services/web-apps/hedgedoc.nix |   966 ++
 nixos/tests/all-tests.nix                    |     2 +-
 nixos/tests/codimd.nix                       |    60 -
 nixos/tests/hedgedoc.nix                     |    60 +
 pkgs/servers/web-apps/codimd/default.nix     |    75 -
 pkgs/servers/web-apps/codimd/package.json    |   208 -
 pkgs/servers/web-apps/codimd/yarn.lock       | 10729 --------------
 pkgs/servers/web-apps/codimd/yarn.nix        | 11885 ---------------
 pkgs/servers/web-apps/hedgedoc/default.nix   |    71 +
 pkgs/servers/web-apps/hedgedoc/package.json  |   209 +
 pkgs/servers/web-apps/hedgedoc/yarn.lock     | 11874 +++++++++++++++
 pkgs/servers/web-apps/hedgedoc/yarn.nix      | 12973 +++++++++++++++++
 pkgs/top-level/aliases.nix                   |     3 +
 pkgs/top-level/all-packages.nix              |     8 +-
 16 files changed, 26162 insertions(+), 23925 deletions(-)
 delete mode 100644 nixos/modules/services/web-apps/codimd.nix
 create mode 100644 nixos/modules/services/web-apps/hedgedoc.nix
 delete mode 100644 nixos/tests/codimd.nix
 create mode 100644 nixos/tests/hedgedoc.nix
 delete mode 100644 pkgs/servers/web-apps/codimd/default.nix
 delete mode 100644 pkgs/servers/web-apps/codimd/package.json
 delete mode 100644 pkgs/servers/web-apps/codimd/yarn.lock
 delete mode 100644 pkgs/servers/web-apps/codimd/yarn.nix
 create mode 100644 pkgs/servers/web-apps/hedgedoc/default.nix
 create mode 100644 pkgs/servers/web-apps/hedgedoc/package.json
 create mode 100644 pkgs/servers/web-apps/hedgedoc/yarn.lock
 create mode 100644 pkgs/servers/web-apps/hedgedoc/yarn.nix

[nixlore: this patch is 2016604 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
diff --git a/nixos/modules/services/web-apps/codimd.nix b/nixos/modules/services/web-apps/codimd.nix
diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
diff --git a/nixos/tests/codimd.nix b/nixos/tests/codimd.nix
diff --git a/nixos/tests/hedgedoc.nix b/nixos/tests/hedgedoc.nix
diff --git a/pkgs/servers/web-apps/codimd/default.nix b/pkgs/servers/web-apps/codimd/default.nix
diff --git a/pkgs/servers/web-apps/codimd/package.json b/pkgs/servers/web-apps/codimd/package.json
diff --git a/pkgs/servers/web-apps/codimd/yarn.lock b/pkgs/servers/web-apps/codimd/yarn.lock
diff --git a/pkgs/servers/web-apps/codimd/yarn.nix b/pkgs/servers/web-apps/codimd/yarn.nix
diff --git a/pkgs/servers/web-apps/hedgedoc/default.nix b/pkgs/servers/web-apps/hedgedoc/default.nix
diff --git a/pkgs/servers/web-apps/hedgedoc/package.json b/pkgs/servers/web-apps/hedgedoc/package.json
diff --git a/pkgs/servers/web-apps/hedgedoc/yarn.lock b/pkgs/servers/web-apps/hedgedoc/yarn.lock
diff --git a/pkgs/servers/web-apps/hedgedoc/yarn.nix b/pkgs/servers/web-apps/hedgedoc/yarn.nix
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/2b9edbfbfc6fa6ff1d7fa8262e03c6d1944d678d.patch
