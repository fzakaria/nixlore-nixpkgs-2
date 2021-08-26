From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musescore: fix JACK output
Date: Thu, 26 Aug 2021 03:15:07 +0000
Message-ID: <135740.patch.4bfe0cb36fc9@nixpkgs.nixlore.dev>
In-Reply-To: <135740@nixpkgs.nixlore.dev>
References: <135740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135740/commits/4bfe0cb36fc9719e53f75aaf71654d739418b267
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It needs to load libjack in audio/drivers/jackweakapi.cpp.
---
 pkgs/applications/audio/musescore/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
index c2a2e7b96031..4b784272c35b 100644
--- a/pkgs/applications/audio/musescore/default.nix
+++ b/pkgs/applications/audio/musescore/default.nix
@@ -27,6 +27,8 @@ mkDerivation rec {
   ];
 
   qtWrapperArgs = [
+    # MuseScore JACK backend loads libjack at runtime.
+    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libjack2 ]}"
     # Work around crash on update from 3.4.2 to 3.5.0
     # https://bugreports.qt.io/browse/QTBUG-85967
     "--set QML_DISABLE_DISK_CACHE 1"
