From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgadmin4: fix build
Date: Sun, 30 Apr 2023 21:30:14 +0000
Message-ID: <229184.patch.8cad3dbe4802@nixpkgs.nixlore.dev>
In-Reply-To: <229184@nixpkgs.nixlore.dev>
References: <229184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229184/commits/8cad3dbe48029cb9def5cdb2409a6c80d3acfe2e
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since the new release of 7.0, the `generated` directory isn't included
in the tarball anymore. This commit will build the frontend so
pgadmin can function again.

Fixes https://github.com/NixOS/nixpkgs/pull/226675#issuecomment-1529033940

Also this commit will switch to the Github source and will not
need the package.json and yarn.{lock,nix} files anymore, since the
mkYarnModules part has been removed.

Also, since we don't depend on those files anymore and we switched
to Github, the `update.sh` script has been superseeded and isn't
needed anymore.

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/tools/admin/pgadmin/default.nix  |    56 +-
 pkgs/tools/admin/pgadmin/package.json |   195 -
 pkgs/tools/admin/pgadmin/update.sh    |    27 -
 pkgs/tools/admin/pgadmin/yarn.lock    | 10755 ----------------------
 pkgs/tools/admin/pgadmin/yarn.nix     | 11647 ------------------------
 5 files changed, 33 insertions(+), 22647 deletions(-)
 delete mode 100644 pkgs/tools/admin/pgadmin/package.json
 delete mode 100755 pkgs/tools/admin/pgadmin/update.sh
 delete mode 100644 pkgs/tools/admin/pgadmin/yarn.lock
 delete mode 100644 pkgs/tools/admin/pgadmin/yarn.nix

[nixlore: this patch is 1066024 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
diff --git a/pkgs/tools/admin/pgadmin/package.json b/pkgs/tools/admin/pgadmin/package.json
diff --git a/pkgs/tools/admin/pgadmin/update.sh b/pkgs/tools/admin/pgadmin/update.sh
diff --git a/pkgs/tools/admin/pgadmin/yarn.lock b/pkgs/tools/admin/pgadmin/yarn.lock
diff --git a/pkgs/tools/admin/pgadmin/yarn.nix b/pkgs/tools/admin/pgadmin/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/8cad3dbe48029cb9def5cdb2409a6c80d3acfe2e.patch
