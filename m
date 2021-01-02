From: "Tikhon Jelvis" <tikhon@jelv.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] r-modules: update cran and bioc packages
Date: Sat, 02 Jan 2021 23:05:40 +0000
Message-ID: <108268.patch.70cd2cb336fb@nixpkgs.nixlore.dev>
In-Reply-To: <108268@nixpkgs.nixlore.dev>
References: <108268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108268/commits/70cd2cb336fb0ba75f52590e3e2674ea1dd39789
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last snapshot was 4 months ago (2020-08-19). I also found that I needed newer definitions when I was trying to fix the R arrow package.

This update required a couple of manual changes:

  1. Removing a few deleted packages from default.nix
  2. Renaming the "assert" package to "r_assert" in generate-r-packages.R because "assert" is a keyword in Nix
---
 doc/languages-frameworks/r.section.md         |    6 +
 .../r-modules/bioc-annotation-packages.nix    |    2 +-
 .../r-modules/bioc-experiment-packages.nix    |   10 +-
 pkgs/development/r-modules/bioc-packages.nix  |  192 +-
 pkgs/development/r-modules/cran-packages.nix  | 6379 +++++++++--------
 pkgs/development/r-modules/default.nix        |    8 -
 .../r-modules/generate-r-packages.R           |    8 +-
 7 files changed, 3657 insertions(+), 2948 deletions(-)

[nixlore: this patch is 2911014 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/languages-frameworks/r.section.md b/doc/languages-frameworks/r.section.md
diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
diff --git a/pkgs/development/r-modules/generate-r-packages.R b/pkgs/development/r-modules/generate-r-packages.R

The whole patch: https://github.com/NixOS/nixpkgs/commit/70cd2cb336fb0ba75f52590e3e2674ea1dd39789.patch
