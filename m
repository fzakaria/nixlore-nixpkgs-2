From: "Florian Finkernagel" <finkernagel@imt.uni-marburg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kent: restore building version 404
Date: Tue, 20 Dec 2022 10:48:55 +0000
Message-ID: <206991.patch.b3dd4ac8abd6@nixpkgs.nixlore.dev>
In-Reply-To: <206991@nixpkgs.nixlore.dev>
References: <206991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206991/commits/b3dd4ac8abd6563342c4dc52325c9bf71944cff5
X-GitHub-Login: TyberiusPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes in compiler ecosystem require a minor patch.

See https://github.com/ucscGenomeBrowser/kent/pull/54

Closes [195704].
---
 pkgs/applications/science/biology/kent/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/kent/default.nix b/pkgs/applications/science/biology/kent/default.nix
index 12bbfa09c251..1d36831f8069 100644
--- a/pkgs/applications/science/biology/kent/default.nix
+++ b/pkgs/applications/science/biology/kent/default.nix
@@ -10,6 +10,7 @@
 , bash
 , fetchFromGitHub
 , which
+, fetchpatch
 }:
 stdenv.mkDerivation rec {
   pname = "kent";
@@ -24,13 +25,15 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libpng libuuid zlib bzip2 xz openssl curl libmysqlclient ];
 
-  patchPhase = ''
+  prePatch = ''
     substituteInPlace ./src/checkUmask.sh \
       --replace "/bin/bash" "${bash}/bin/bash"
 
     substituteInPlace ./src/hg/sqlEnvTest.sh \
       --replace "which mysql_config" "${which}/bin/which ${libmysqlclient}/bin/mysql_config"
+
   '';
+  patches = [(fetchpatch { url = "https://github.com/ucscGenomeBrowser/kent/commit/316e4fd40f53c96850128fd65097a42623d1e736.patch"; sha256 = "sha256-wr3NP5qoSonKz1TLKtQyrTPErCOk2gC1RimcX0tE7cM="; })];
 
   buildPhase = ''
     export MACHTYPE=$(uname -m)
