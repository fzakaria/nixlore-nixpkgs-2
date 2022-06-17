From: "Goetz" <goetz-dev@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] RStudio: 1.4.1717 -> 2022.02.3+492
Date: Fri, 17 Jun 2022 15:02:52 +0000
Message-ID: <178033.patch.4dcdd9b9bcf0@nixpkgs.nixlore.dev>
In-Reply-To: <178033@nixpkgs.nixlore.dev>
References: <178033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178033/commits/4dcdd9b9bcf0138198e403a5b76bc56ed1c6cf61
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old version does not compile with gcc11. Also the used nixos-22.05
libraries (R interpreter) have changed their interfaces that have to be
also patched. Updating RStudio is usefull.

(cherry picked from commit bbfc6883de78c44c1d59221668e4e6b396377389)
---
 pkgs/applications/editors/rstudio/default.nix |   31 +-
 .../editors/rstudio/disable-quarto.patch      |   22 +
 .../editors/rstudio/fix-resources-path.patch  |   19 +
 .../applications/editors/rstudio/package.json |   72 +-
 .../editors/rstudio/use-system-node.patch     |   28 +
 pkgs/applications/editors/rstudio/yarn.lock   |  913 +++++---
 .../applications/editors/rstudio/yarndeps.nix | 1956 ++++++++++-------
 7 files changed, 1965 insertions(+), 1076 deletions(-)
 create mode 100644 pkgs/applications/editors/rstudio/disable-quarto.patch
 create mode 100644 pkgs/applications/editors/rstudio/fix-resources-path.patch
 create mode 100644 pkgs/applications/editors/rstudio/use-system-node.patch

[nixlore: this patch is 315624 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
diff --git a/pkgs/applications/editors/rstudio/disable-quarto.patch b/pkgs/applications/editors/rstudio/disable-quarto.patch
diff --git a/pkgs/applications/editors/rstudio/fix-resources-path.patch b/pkgs/applications/editors/rstudio/fix-resources-path.patch
diff --git a/pkgs/applications/editors/rstudio/package.json b/pkgs/applications/editors/rstudio/package.json
diff --git a/pkgs/applications/editors/rstudio/use-system-node.patch b/pkgs/applications/editors/rstudio/use-system-node.patch
diff --git a/pkgs/applications/editors/rstudio/yarn.lock b/pkgs/applications/editors/rstudio/yarn.lock
diff --git a/pkgs/applications/editors/rstudio/yarndeps.nix b/pkgs/applications/editors/rstudio/yarndeps.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/4dcdd9b9bcf0138198e403a5b76bc56ed1c6cf61.patch
