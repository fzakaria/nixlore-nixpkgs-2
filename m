From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] beetsPackages: fix input ordering
Date: Sun, 08 May 2022 05:33:15 +0000
Message-ID: <172032.patch.98a9194800c6@nixpkgs.nixlore.dev>
In-Reply-To: <172032@nixpkgs.nixlore.dev>
References: <172032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172032/commits/98a9194800c6b4834f2b415a0fb7e1a67383d934
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/builtin-plugins.nix | 3 ++-
 pkgs/tools/audio/beets/common.nix          | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/audio/beets/builtin-plugins.nix b/pkgs/tools/audio/beets/builtin-plugins.nix
index ee7da8d2033f..886ba7f66823 100644
--- a/pkgs/tools/audio/beets/builtin-plugins.nix
+++ b/pkgs/tools/audio/beets/builtin-plugins.nix
@@ -1,10 +1,11 @@
-{ stdenv, lib
+{ stdenv
 , aacgain ? null
 , essentia-extractor ? null
 , ffmpeg ? null
 , flac ? null
 , imagemagick ? null
 , keyfinder-cli ? null
+, lib
 , mp3gain ? null
 , mp3val ? null
 , python3Packages
diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
index d3b37ec499eb..8007a1ffc60e 100644
--- a/pkgs/tools/audio/beets/common.nix
+++ b/pkgs/tools/audio/beets/common.nix
@@ -1,9 +1,10 @@
-{ stdenv, lib
+{ stdenv
 , bashInteractive
 , diffPlugins
 , glibcLocales
 , gobject-introspection
 , gst_all_1
+, lib
 , python3Packages
 , runtimeShell
 , writeScript
