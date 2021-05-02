From: "Vincenzo Mantova" <xworld21@users.sf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] texlive: add new tlpdb parser
Date: Sun, 02 May 2021 13:32:19 +0000
Message-ID: <121511.patch.4fe3d32ffee0@nixpkgs.nixlore.dev>
In-Reply-To: <121511@nixpkgs.nixlore.dev>
References: <121511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121511/commits/4fe3d32ffee08a534ebbc87e172c55074858cfea
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new parser exposes details about hyphenation patterns and formats,
and reports errors if the database adds new information.
---
 .../typesetting/tex/texlive/UPGRADING.md      |    19 +-
 .../tools/typesetting/tex/texlive/default.nix |    59 +-
 pkgs/tools/typesetting/tex/texlive/pkgs.nix   | 36741 -----------
 .../tex/texlive/texlive-snapshot.nix          |    21 +
 .../tex/texlive/texlive-snapshot.tlpdb.json   | 53848 ++++++++++++++++
 pkgs/tools/typesetting/tex/texlive/tl2nix.sed |    34 -
 .../typesetting/tex/texlive/tlpdb2json.pl     |   410 +
 7 files changed, 54325 insertions(+), 36807 deletions(-)
 delete mode 100644 pkgs/tools/typesetting/tex/texlive/pkgs.nix
 create mode 100644 pkgs/tools/typesetting/tex/texlive/texlive-snapshot.nix
 create mode 100644 pkgs/tools/typesetting/tex/texlive/texlive-snapshot.tlpdb.json
 delete mode 100644 pkgs/tools/typesetting/tex/texlive/tl2nix.sed
 create mode 100644 pkgs/tools/typesetting/tex/texlive/tlpdb2json.pl

[nixlore: this patch is 3689392 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/pkgs.nix b/pkgs/tools/typesetting/tex/texlive/pkgs.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/texlive-snapshot.nix b/pkgs/tools/typesetting/tex/texlive/texlive-snapshot.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/texlive-snapshot.tlpdb.json b/pkgs/tools/typesetting/tex/texlive/texlive-snapshot.tlpdb.json
diff --git a/pkgs/tools/typesetting/tex/texlive/tl2nix.sed b/pkgs/tools/typesetting/tex/texlive/tl2nix.sed
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb2json.pl b/pkgs/tools/typesetting/tex/texlive/tlpdb2json.pl

The whole patch: https://github.com/NixOS/nixpkgs/commit/4fe3d32ffee08a534ebbc87e172c55074858cfea.patch
