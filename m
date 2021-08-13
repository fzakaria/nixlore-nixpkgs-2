From: "Kid" <44045911+kidonng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yt-dlp: 2021.08.02 -> 2021.08.10
Date: Fri, 13 Aug 2021 12:47:07 +0000
Message-ID: <133762.patch.35495aa0553a@nixpkgs.nixlore.dev>
In-Reply-To: <133762@nixpkgs.nixlore.dev>
References: <133762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133762/commits/35495aa0553ac324af2bbc24d12be50a006a3f8e
X-GitHub-Login: kidonng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/yt-dlp/default.nix | 25 +++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/misc/yt-dlp/default.nix b/pkgs/tools/misc/yt-dlp/default.nix
index 8f5e14a24039..2cbdf1905e26 100644
--- a/pkgs/tools/misc/yt-dlp/default.nix
+++ b/pkgs/tools/misc/yt-dlp/default.nix
@@ -1,6 +1,5 @@
-{ lib, fetchurl, buildPythonPackage
+{ lib, fetchPypi, buildPythonPackage
 , zip, ffmpeg, rtmpdump, phantomjs2, atomicparsley, pycryptodome, pandoc
-, fetchFromGitHub
 , websockets, mutagen
 , ffmpegSupport ? true
 , rtmpSupport ? true
@@ -10,18 +9,20 @@
 
 buildPythonPackage rec {
   pname = "yt-dlp";
-  # The websites yt-dlp deals with are a very moving target. That means that
-  # downloads break constantly. Because of that, updates should always be backported
-  # to the latest stable release.
-  version = "2021.08.02";
-
-  src = fetchFromGitHub {
-    owner = "yt-dlp";
-    repo = "yt-dlp";
-    rev = version;
-    sha256 = "QEJKOZGVQNXLU8GfTbwBx2Zv3KO++ozTJcXLWxXA4hI=";
+  version = "2021.08.10";
+
+  src = fetchPypi {
+    inherit pname;
+    version = with lib; concatMapStringsSep "." (removePrefix "0") (with versions; [(major version) (minor version) (patch version)]);
+    sha256 = "0h2jybl39mfiv5qd5q6mm8y3ks4y221lfg246z8kf7b4qi6vz8cd";
   };
 
+  # build_lazy_extractors assumes this directory exists
+  # but it is not present in the pypi package
+  postPatch = ''
+    mkdir -p ytdlp_plugins/extractor
+  '';
+
   nativeBuildInputs = [ installShellFiles makeWrapper ];
   buildInputs = [ zip pandoc ];
   propagatedBuildInputs = [ websockets mutagen ]
