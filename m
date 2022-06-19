From: "Jamie Quigley" <jamie@quigley.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: move all cargo subcommands to `pkgs/development/tools/rust/`
Date: Sun, 19 Jun 2022 16:47:23 +0000
Message-ID: <178261.patch.6f7502f32508@nixpkgs.nixlore.dev>
In-Reply-To: <178261@nixpkgs.nixlore.dev>
References: <178261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178261/commits/6f7502f325084646dbc9b04fb7e2fd9cace7b25b
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/cargo-flamegraph/default.nix        |   40 -
 pkgs/development/tools/cargo-web/default.nix  |   27 -
 .../tools/rust/cargo-about/default.nix        |   31 +
 .../rust/cargo-about/zstd-pkg-config.patch    |   39 +
 .../tools/rust/cargo-audit/default.nix        |   46 +
 .../tools/rust/cargo-deb/default.nix          |   49 +
 .../tools/rust/cargo-deps/default.nix         |   20 +
 .../tools/rust/cargo-download/Cargo.nix       |  675 +++
 .../tools/rust/cargo-download/crates-io.nix   | 5289 +++++++++++++++++
 .../tools/rust/cargo-download/default.nix     |   14 +
 .../tools/rust/cargo-edit/default.nix         |   41 +
 .../tools/rust/cargo-flamegraph/default.nix   |   40 +
 .../tools/rust/cargo-graph/default.nix        |   22 +
 .../tools/rust/cargo-kcov/default.nix         |   35 +
 .../tools/rust/cargo-license/default.nix      |   20 +
 .../tools/rust/cargo-outdated/default.nix     |   38 +
 .../tools/rust/cargo-release/default.nix      |   27 +
 .../tools/rust/cargo-update/default.nix       |   49 +
 .../tools/rust/cargo-web/default.nix          |   27 +
 .../cargo-about/default.nix                   |   31 -
 .../cargo-about/zstd-pkg-config.patch         |   39 -
 .../cargo-audit/default.nix                   |   46 -
 .../package-management/cargo-deb/default.nix  |   49 -
 .../package-management/cargo-deps/default.nix |   20 -
 .../cargo-download/Cargo.nix                  |  675 ---
 .../cargo-download/crates-io.nix              | 5289 -----------------
 .../cargo-download/default.nix                |   14 -
 .../package-management/cargo-edit/default.nix |   41 -
 .../cargo-graph/default.nix                   |   22 -
 .../package-management/cargo-kcov/default.nix |   35 -
 .../cargo-license/default.nix                 |   20 -
 .../cargo-outdated/default.nix                |   38 -
 .../cargo-release/default.nix                 |   27 -
 .../cargo-update/default.nix                  |   49 -
 pkgs/top-level/all-packages.nix               |   28 +-
 35 files changed, 6476 insertions(+), 6476 deletions(-)
 delete mode 100644 pkgs/development/tools/cargo-flamegraph/default.nix
 delete mode 100644 pkgs/development/tools/cargo-web/default.nix
 create mode 100644 pkgs/development/tools/rust/cargo-about/default.nix
 create mode 100644 pkgs/development/tools/rust/cargo-about/zstd-pkg-config.patch
 create mode 100644 pkgs/development/tools/rust/cargo-audit/default.nix
 create mode 100644 pkgs/development/tools/rust/cargo-deb/default.nix
 create mode 100644 pkgs/development/tools/rust/cargo-deps/default.nix
 create mode 100644 pkgs/development/tools/rust/cargo-download/Cargo.nix
 create mode 100644 pkgs/development/tools/rust/cargo-download/crates-io.nix
 create mode 100644 pkgs/development/tools/rust/cargo-download/default.nix
 create mode 100644 pkgs/development/tools/rust/cargo-edit/default.nix
 create mode 100644 pkgs/development/tools/rust/cargo-flamegraph/default.nix
 create mode 100644 pkgs/development/tools/rust/cargo-graph/default.nix
 create mode 100644 pkgs/development/tools/rust/cargo-kcov/default.nix
 create mode 100644 pkgs/development/tools/rust/cargo-license/default.nix
 create mode 100644 pkgs/development/tools/rust/cargo-outdated/default.nix
 create mode 100644 pkgs/development/tools/rust/cargo-release/default.nix
 create mode 100644 pkgs/development/tools/rust/cargo-update/default.nix
 create mode 100644 pkgs/development/tools/rust/cargo-web/default.nix
 delete mode 100644 pkgs/tools/package-management/cargo-about/default.nix
 delete mode 100644 pkgs/tools/package-management/cargo-about/zstd-pkg-config.patch
 delete mode 100644 pkgs/tools/package-management/cargo-audit/default.nix
 delete mode 100644 pkgs/tools/package-management/cargo-deb/default.nix
 delete mode 100644 pkgs/tools/package-management/cargo-deps/default.nix
 delete mode 100644 pkgs/tools/package-management/cargo-download/Cargo.nix
 delete mode 100644 pkgs/tools/package-management/cargo-download/crates-io.nix
 delete mode 100644 pkgs/tools/package-management/cargo-download/default.nix
 delete mode 100644 pkgs/tools/package-management/cargo-edit/default.nix
 delete mode 100644 pkgs/tools/package-management/cargo-graph/default.nix
 delete mode 100644 pkgs/tools/package-management/cargo-kcov/default.nix
 delete mode 100644 pkgs/tools/package-management/cargo-license/default.nix
 delete mode 100644 pkgs/tools/package-management/cargo-outdated/default.nix
 delete mode 100644 pkgs/tools/package-management/cargo-release/default.nix
 delete mode 100644 pkgs/tools/package-management/cargo-update/default.nix

[nixlore: this patch is 563944 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/tools/cargo-flamegraph/default.nix b/pkgs/development/tools/cargo-flamegraph/default.nix
diff --git a/pkgs/development/tools/cargo-web/default.nix b/pkgs/development/tools/cargo-web/default.nix
diff --git a/pkgs/development/tools/rust/cargo-about/default.nix b/pkgs/development/tools/rust/cargo-about/default.nix
diff --git a/pkgs/development/tools/rust/cargo-about/zstd-pkg-config.patch b/pkgs/development/tools/rust/cargo-about/zstd-pkg-config.patch
diff --git a/pkgs/development/tools/rust/cargo-audit/default.nix b/pkgs/development/tools/rust/cargo-audit/default.nix
diff --git a/pkgs/development/tools/rust/cargo-deb/default.nix b/pkgs/development/tools/rust/cargo-deb/default.nix
diff --git a/pkgs/development/tools/rust/cargo-deps/default.nix b/pkgs/development/tools/rust/cargo-deps/default.nix
diff --git a/pkgs/development/tools/rust/cargo-download/Cargo.nix b/pkgs/development/tools/rust/cargo-download/Cargo.nix
diff --git a/pkgs/development/tools/rust/cargo-download/crates-io.nix b/pkgs/development/tools/rust/cargo-download/crates-io.nix
diff --git a/pkgs/development/tools/rust/cargo-download/default.nix b/pkgs/development/tools/rust/cargo-download/default.nix
diff --git a/pkgs/development/tools/rust/cargo-edit/default.nix b/pkgs/development/tools/rust/cargo-edit/default.nix
diff --git a/pkgs/development/tools/rust/cargo-flamegraph/default.nix b/pkgs/development/tools/rust/cargo-flamegraph/default.nix
diff --git a/pkgs/development/tools/rust/cargo-graph/default.nix b/pkgs/development/tools/rust/cargo-graph/default.nix
diff --git a/pkgs/development/tools/rust/cargo-kcov/default.nix b/pkgs/development/tools/rust/cargo-kcov/default.nix
diff --git a/pkgs/development/tools/rust/cargo-license/default.nix b/pkgs/development/tools/rust/cargo-license/default.nix
diff --git a/pkgs/development/tools/rust/cargo-outdated/default.nix b/pkgs/development/tools/rust/cargo-outdated/default.nix
diff --git a/pkgs/development/tools/rust/cargo-release/default.nix b/pkgs/development/tools/rust/cargo-release/default.nix
diff --git a/pkgs/development/tools/rust/cargo-update/default.nix b/pkgs/development/tools/rust/cargo-update/default.nix
diff --git a/pkgs/development/tools/rust/cargo-web/default.nix b/pkgs/development/tools/rust/cargo-web/default.nix
diff --git a/pkgs/tools/package-management/cargo-about/default.nix b/pkgs/tools/package-management/cargo-about/default.nix
diff --git a/pkgs/tools/package-management/cargo-about/zstd-pkg-config.patch b/pkgs/tools/package-management/cargo-about/zstd-pkg-config.patch
diff --git a/pkgs/tools/package-management/cargo-audit/default.nix b/pkgs/tools/package-management/cargo-audit/default.nix
diff --git a/pkgs/tools/package-management/cargo-deb/default.nix b/pkgs/tools/package-management/cargo-deb/default.nix
diff --git a/pkgs/tools/package-management/cargo-deps/default.nix b/pkgs/tools/package-management/cargo-deps/default.nix
diff --git a/pkgs/tools/package-management/cargo-download/Cargo.nix b/pkgs/tools/package-management/cargo-download/Cargo.nix
diff --git a/pkgs/tools/package-management/cargo-download/crates-io.nix b/pkgs/tools/package-management/cargo-download/crates-io.nix
diff --git a/pkgs/tools/package-management/cargo-download/default.nix b/pkgs/tools/package-management/cargo-download/default.nix
diff --git a/pkgs/tools/package-management/cargo-edit/default.nix b/pkgs/tools/package-management/cargo-edit/default.nix
diff --git a/pkgs/tools/package-management/cargo-graph/default.nix b/pkgs/tools/package-management/cargo-graph/default.nix
diff --git a/pkgs/tools/package-management/cargo-kcov/default.nix b/pkgs/tools/package-management/cargo-kcov/default.nix
diff --git a/pkgs/tools/package-management/cargo-license/default.nix b/pkgs/tools/package-management/cargo-license/default.nix
diff --git a/pkgs/tools/package-management/cargo-outdated/default.nix b/pkgs/tools/package-management/cargo-outdated/default.nix
diff --git a/pkgs/tools/package-management/cargo-release/default.nix b/pkgs/tools/package-management/cargo-release/default.nix
diff --git a/pkgs/tools/package-management/cargo-update/default.nix b/pkgs/tools/package-management/cargo-update/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/6f7502f325084646dbc9b04fb7e2fd9cace7b25b.patch
