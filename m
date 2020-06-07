From: "numinit" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Rework androidenv package generation
Date: Sun, 07 Jun 2020 22:33:24 +0000
Message-ID: <89775.patch.5b91d4ab6574@nixpkgs.nixlore.dev>
In-Reply-To: <89775@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775/commits/5b91d4ab65748285ffad3e309bba2e7475c7d3db
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

androidenv did not previously write license files, which caused certain
gradle-based Android tools to fail. Restructure androidenv's list of
Android packages into a single repo.json file to prevent duplication
and enable us to extract the EULA texts, which we then hash with
builtins.hashString to produce the license files that Android gradle
tools look for.

Remove includeDocs and lldbVersions, as these have been removed
from the Android package repositories.

Improve documentation and examples.
---
 doc/languages-frameworks/android.section.md   |  159 +-
 nixos/doc/manual/release-notes/rl-2103.xml    |   16 +
 pkgs/development/mobile/androidenv/.gitignore |    2 +
 pkgs/development/mobile/androidenv/cmake.nix  |    4 +-
 .../androidenv/compose-android-packages.nix   |  197 +-
 .../mobile/androidenv/convertaddons.xsl       |  128 -
 .../mobile/androidenv/convertpackages.xsl     |  116 -
 .../mobile/androidenv/convertsystemimages.xsl |   76 -
 .../mobile/androidenv/examples/shell.nix      |  145 +
 .../mobile/androidenv/fetchrepo.sh            |   26 +
 .../development/mobile/androidenv/generate.sh |   37 +-
 .../mobile/androidenv/generated/addons.nix    |  964 ---
 .../mobile/androidenv/generated/packages.nix  | 2563 --------
 .../generated/system-images-android-tv.nix    |  114 -
 .../system-images-android-wear-cn.nix         |   44 -
 .../generated/system-images-android-wear.nix  |   64 -
 .../generated/system-images-android.nix       |  364 --
 .../generated/system-images-google_apis.nix   |  384 --
 .../system-images-google_apis_playstore.nix   |   64 -
 pkgs/development/mobile/androidenv/lldb.nix   |   12 -
 pkgs/development/mobile/androidenv/mkrepo.rb  |  321 +
 pkgs/development/mobile/androidenv/mkrepo.sh  |   19 +
 .../mobile/androidenv/ndk-bundle/default.nix  |   32 +-
 .../mobile/androidenv/querypackages.sh        |   36 +-
 pkgs/development/mobile/androidenv/repo.json  | 5343 +++++++++++++++++
 25 files changed, 6161 insertions(+), 5069 deletions(-)
 create mode 100644 pkgs/development/mobile/androidenv/.gitignore
 delete mode 100644 pkgs/development/mobile/androidenv/convertaddons.xsl
 delete mode 100644 pkgs/development/mobile/androidenv/convertpackages.xsl
 delete mode 100644 pkgs/development/mobile/androidenv/convertsystemimages.xsl
 create mode 100644 pkgs/development/mobile/androidenv/examples/shell.nix
 create mode 100755 pkgs/development/mobile/androidenv/fetchrepo.sh
 delete mode 100644 pkgs/development/mobile/androidenv/generated/addons.nix
 delete mode 100644 pkgs/development/mobile/androidenv/generated/packages.nix
 delete mode 100644 pkgs/development/mobile/androidenv/generated/system-images-android-tv.nix
 delete mode 100644 pkgs/development/mobile/androidenv/generated/system-images-android-wear-cn.nix
 delete mode 100644 pkgs/development/mobile/androidenv/generated/system-images-android-wear.nix
 delete mode 100644 pkgs/development/mobile/androidenv/generated/system-images-android.nix
 delete mode 100644 pkgs/development/mobile/androidenv/generated/system-images-google_apis.nix
 delete mode 100644 pkgs/development/mobile/androidenv/generated/system-images-google_apis_playstore.nix
 delete mode 100644 pkgs/development/mobile/androidenv/lldb.nix
 create mode 100644 pkgs/development/mobile/androidenv/mkrepo.rb
 create mode 100755 pkgs/development/mobile/androidenv/mkrepo.sh
 mode change 100644 => 100755 pkgs/development/mobile/androidenv/querypackages.sh
 create mode 100644 pkgs/development/mobile/androidenv/repo.json

[nixlore: this patch is 526352 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/languages-frameworks/android.section.md b/doc/languages-frameworks/android.section.md
diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
diff --git a/pkgs/development/mobile/androidenv/.gitignore b/pkgs/development/mobile/androidenv/.gitignore
diff --git a/pkgs/development/mobile/androidenv/cmake.nix b/pkgs/development/mobile/androidenv/cmake.nix
diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
diff --git a/pkgs/development/mobile/androidenv/convertaddons.xsl b/pkgs/development/mobile/androidenv/convertaddons.xsl
diff --git a/pkgs/development/mobile/androidenv/convertpackages.xsl b/pkgs/development/mobile/androidenv/convertpackages.xsl
diff --git a/pkgs/development/mobile/androidenv/convertsystemimages.xsl b/pkgs/development/mobile/androidenv/convertsystemimages.xsl
diff --git a/pkgs/development/mobile/androidenv/examples/shell.nix b/pkgs/development/mobile/androidenv/examples/shell.nix
diff --git a/pkgs/development/mobile/androidenv/fetchrepo.sh b/pkgs/development/mobile/androidenv/fetchrepo.sh
diff --git a/pkgs/development/mobile/androidenv/generate.sh b/pkgs/development/mobile/androidenv/generate.sh
diff --git a/pkgs/development/mobile/androidenv/generated/addons.nix b/pkgs/development/mobile/androidenv/generated/addons.nix
diff --git a/pkgs/development/mobile/androidenv/generated/packages.nix b/pkgs/development/mobile/androidenv/generated/packages.nix
diff --git a/pkgs/development/mobile/androidenv/generated/system-images-android-tv.nix b/pkgs/development/mobile/androidenv/generated/system-images-android-tv.nix
diff --git a/pkgs/development/mobile/androidenv/generated/system-images-android-wear-cn.nix b/pkgs/development/mobile/androidenv/generated/system-images-android-wear-cn.nix
diff --git a/pkgs/development/mobile/androidenv/generated/system-images-android-wear.nix b/pkgs/development/mobile/androidenv/generated/system-images-android-wear.nix
diff --git a/pkgs/development/mobile/androidenv/generated/system-images-android.nix b/pkgs/development/mobile/androidenv/generated/system-images-android.nix
diff --git a/pkgs/development/mobile/androidenv/generated/system-images-google_apis.nix b/pkgs/development/mobile/androidenv/generated/system-images-google_apis.nix
diff --git a/pkgs/development/mobile/androidenv/generated/system-images-google_apis_playstore.nix b/pkgs/development/mobile/androidenv/generated/system-images-google_apis_playstore.nix
diff --git a/pkgs/development/mobile/androidenv/lldb.nix b/pkgs/development/mobile/androidenv/lldb.nix
diff --git a/pkgs/development/mobile/androidenv/mkrepo.rb b/pkgs/development/mobile/androidenv/mkrepo.rb
diff --git a/pkgs/development/mobile/androidenv/mkrepo.sh b/pkgs/development/mobile/androidenv/mkrepo.sh
diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
diff --git a/pkgs/development/mobile/androidenv/querypackages.sh b/pkgs/development/mobile/androidenv/querypackages.sh
diff --git a/pkgs/development/mobile/androidenv/repo.json b/pkgs/development/mobile/androidenv/repo.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/5b91d4ab65748285ffad3e309bba2e7475c7d3db.patch
