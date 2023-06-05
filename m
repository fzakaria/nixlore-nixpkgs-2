From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] apache-airflow: remove from main pythonPackages
Date: Mon, 05 Jun 2023 18:41:32 +0000
Message-ID: <236131.patch.f775586247b7@nixpkgs.nixlore.dev>
In-Reply-To: <236131@nixpkgs.nixlore.dev>
References: <236131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236131/commits/f775586247b7e994cb3d75e9405d047c89f80461
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

now exists solely as an application because its version demands
can't be met by the main pythonPackages. however, exposes its
modified python package set through passthru.pythonPackages which
can may be used by occasional external scripts etc. which need to
import airflow modules

(cherry picked from commit 08126bf314038095936690896a81f0d6a7385b4e
with modifications)
---
 ...fix-yarn-warning-from-d3-color-27139.patch |    51 -
 .../python-modules/apache-airflow/default.nix |   318 -
 .../apache-airflow/package.json               |   138 -
 .../apache-airflow/providers.nix              |   319 -
 .../apache-airflow/update-providers.py        |   227 -
 .../python-modules/apache-airflow/yarn.lock   | 11921 ---------------
 .../python-modules/apache-airflow/yarn.nix    | 12349 ----------------
 ...fix-yarn-warning-from-d3-color-27139.patch |    51 +
 pkgs/servers/apache-airflow/default.nix       |    43 +-
 pkgs/servers/apache-airflow/package.json      |   138 +
 pkgs/servers/apache-airflow/providers.nix     |   319 +
 .../servers/apache-airflow/python-package.nix |   318 +
 .../apache-airflow/update-providers.py        |   227 +
 pkgs/servers/apache-airflow/yarn.lock         | 11921 +++++++++++++++
 pkgs/servers/apache-airflow/yarn.nix          | 12349 ++++++++++++++++
 pkgs/top-level/python-packages.nix            |     2 -
 16 files changed, 25363 insertions(+), 25328 deletions(-)
 delete mode 100644 pkgs/development/python-modules/apache-airflow/0001-Revert-fix-yarn-warning-from-d3-color-27139.patch
 delete mode 100644 pkgs/development/python-modules/apache-airflow/default.nix
 delete mode 100644 pkgs/development/python-modules/apache-airflow/package.json
 delete mode 100644 pkgs/development/python-modules/apache-airflow/providers.nix
 delete mode 100755 pkgs/development/python-modules/apache-airflow/update-providers.py
 delete mode 100644 pkgs/development/python-modules/apache-airflow/yarn.lock
 delete mode 100644 pkgs/development/python-modules/apache-airflow/yarn.nix
 create mode 100644 pkgs/servers/apache-airflow/0001-Revert-fix-yarn-warning-from-d3-color-27139.patch
 create mode 100644 pkgs/servers/apache-airflow/package.json
 create mode 100644 pkgs/servers/apache-airflow/providers.nix
 create mode 100644 pkgs/servers/apache-airflow/python-package.nix
 create mode 100755 pkgs/servers/apache-airflow/update-providers.py
 create mode 100644 pkgs/servers/apache-airflow/yarn.lock
 create mode 100644 pkgs/servers/apache-airflow/yarn.nix

[nixlore: this patch is 2389923 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/python-modules/apache-airflow/0001-Revert-fix-yarn-warning-from-d3-color-27139.patch b/pkgs/development/python-modules/apache-airflow/0001-Revert-fix-yarn-warning-from-d3-color-27139.patch
diff --git a/pkgs/development/python-modules/apache-airflow/default.nix b/pkgs/development/python-modules/apache-airflow/default.nix
diff --git a/pkgs/development/python-modules/apache-airflow/package.json b/pkgs/development/python-modules/apache-airflow/package.json
diff --git a/pkgs/development/python-modules/apache-airflow/providers.nix b/pkgs/development/python-modules/apache-airflow/providers.nix
diff --git a/pkgs/development/python-modules/apache-airflow/update-providers.py b/pkgs/development/python-modules/apache-airflow/update-providers.py
diff --git a/pkgs/development/python-modules/apache-airflow/yarn.lock b/pkgs/development/python-modules/apache-airflow/yarn.lock
diff --git a/pkgs/development/python-modules/apache-airflow/yarn.nix b/pkgs/development/python-modules/apache-airflow/yarn.nix
diff --git a/pkgs/servers/apache-airflow/0001-Revert-fix-yarn-warning-from-d3-color-27139.patch b/pkgs/servers/apache-airflow/0001-Revert-fix-yarn-warning-from-d3-color-27139.patch
diff --git a/pkgs/servers/apache-airflow/default.nix b/pkgs/servers/apache-airflow/default.nix
diff --git a/pkgs/servers/apache-airflow/package.json b/pkgs/servers/apache-airflow/package.json
diff --git a/pkgs/servers/apache-airflow/providers.nix b/pkgs/servers/apache-airflow/providers.nix
diff --git a/pkgs/servers/apache-airflow/python-package.nix b/pkgs/servers/apache-airflow/python-package.nix
diff --git a/pkgs/servers/apache-airflow/update-providers.py b/pkgs/servers/apache-airflow/update-providers.py
diff --git a/pkgs/servers/apache-airflow/yarn.lock b/pkgs/servers/apache-airflow/yarn.lock
diff --git a/pkgs/servers/apache-airflow/yarn.nix b/pkgs/servers/apache-airflow/yarn.nix
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f775586247b7e994cb3d75e9405d047c89f80461.patch
