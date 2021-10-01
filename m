From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotify: 2.0.21 -> 2.1.0
Date: Fri, 01 Oct 2021 10:46:39 +0000
Message-ID: <140139.patch.920474b7f775@nixpkgs.nixlore.dev>
In-Reply-To: <140139@nixpkgs.nixlore.dev>
References: <140139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140139/commits/920474b7f7751c4f79a67cafd938d1a2df798d4f
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/gotify/server/releases/tag/v2.0.22
ChangeLog: https://github.com/gotify/server/releases/tag/v2.0.23
ChangeLog: https://github.com/gotify/server/releases/tag/v2.1.0

While the update only contains a few small features and a few bugfixes,
the change was rather messy for us unfortunately:

* It seems as if `npmjs.org`-packages can't be transformed into
  `pkg___pkg-x.y.z` for Yarn's offline cache. The name
  `https___registry.npmjs.org_caniuse_lite___caniuse_lite_1.0.30001237.tgz`
  isn't the problem because when changing the URL "parser" of `yarn2nix`
  to transform this into `org_caniuse_lite___caniuse_lite_1.0.30001237`
  this doesn't help either.

  Instead, I derived the fix from `gitlab`[1] where `yarn.lock` gets
  patched to make sure that it detects the package in the offline-cache
  properly.

* The frontend is now built with `react-scripts`. This is a problem for
  us because it tries to write into `node_modules/.cache` even though
  `node_modules` is a store-path in the context of `yarn2nix`[2].

  The change isn't pretty, but solves the issue for us.

[1] https://github.com/NixOS/nixpkgs/blob/f007b794c758000a275b00dd0695d2fb155195f0/pkgs/applications/version-management/gitlab/default.nix#L85-L86
[2] https://github.com/facebook/create-react-app/issues/11263
---
 pkgs/servers/gotify/package.json   |   41 +-
 pkgs/servers/gotify/source-sha.nix |    2 +-
 pkgs/servers/gotify/ui.nix         |   48 +-
 pkgs/servers/gotify/vendor-sha.nix |    2 +-
 pkgs/servers/gotify/version.nix    |    2 +-
 pkgs/servers/gotify/yarndeps.nix   | 5704 +++++++++++++++++-----------
 6 files changed, 3530 insertions(+), 2269 deletions(-)

[nixlore: this patch is 407337 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/gotify/package.json b/pkgs/servers/gotify/package.json
diff --git a/pkgs/servers/gotify/source-sha.nix b/pkgs/servers/gotify/source-sha.nix
diff --git a/pkgs/servers/gotify/ui.nix b/pkgs/servers/gotify/ui.nix
diff --git a/pkgs/servers/gotify/vendor-sha.nix b/pkgs/servers/gotify/vendor-sha.nix
diff --git a/pkgs/servers/gotify/version.nix b/pkgs/servers/gotify/version.nix
diff --git a/pkgs/servers/gotify/yarndeps.nix b/pkgs/servers/gotify/yarndeps.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/920474b7f7751c4f79a67cafd938d1a2df798d4f.patch
