From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pgadmin4: 7.0 -> 7.1
Date: Mon, 15 May 2023 09:12:53 +0000
Message-ID: <232012.patch.fa770eff5974@nixpkgs.nixlore.dev>
In-Reply-To: <232012@nixpkgs.nixlore.dev>
References: <232012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232012/commits/fa770eff5974c6e6e66c299ee3c8f0dae80f69ad
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has changed their `yarn.lock` file format to v2.
This introduces complications with nixpkgs, which needs the v1
file format. There is also a number of problems with the v2 version
(e.g. reproducibility or missing integrity fields) which makes the
direct use of v2 lockfile impossible.

Due to this change, we will need to convert the lockfile beforehand
and add it to nixpkgs. Due to issues with reproducibility it isn't
feasable to convert the lockfile within the `pgadmin` derivation.

For this commit I added the converted `yarn.lock` file and will add the
corresponding update script, once #231687 has been merged. (This adds
the tool to convert most of the v2 file to v1 and adds metadata to the
lockfile)

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/tools/admin/pgadmin/default.nix |    13 +-
 pkgs/tools/admin/pgadmin/yarn.lock   | 10790 +++++++++++++++++++++++++
 2 files changed, 10799 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/tools/admin/pgadmin/yarn.lock

[nixlore: this patch is 516872 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
diff --git a/pkgs/tools/admin/pgadmin/yarn.lock b/pkgs/tools/admin/pgadmin/yarn.lock

The whole patch: https://github.com/NixOS/nixpkgs/commit/fa770eff5974c6e6e66c299ee3c8f0dae80f69ad.patch
