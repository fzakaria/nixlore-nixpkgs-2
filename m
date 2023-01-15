From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] dtv-scan-tables: set PREFIX=$out, put files in `/share/dvbv5/..`
Date: Sun, 15 Jan 2023 12:52:44 +0000
Message-ID: <210907.patch.f6e4fe96f4b2@nixpkgs.nixlore.dev>
In-Reply-To: <210907@nixpkgs.nixlore.dev>
References: <210907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210907/commits/f6e4fe96f4b2f8c4b7fb2b0a46290cf4e4e10860
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This changes the output directory layout:
Channel files are placed in `$out/share/dvbv5/dvb-xyz`
instead of `$out/dvbv5/dvb-xyz`.
This is closer to the layout common for other packages
and facilitates merging packages with `buildEnv`.

The only depender `tvheadend` is updated accordingly.
---
 pkgs/data/misc/dtv-scan-tables/default.nix | 4 ++--
 pkgs/servers/tvheadend/default.nix         | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/misc/dtv-scan-tables/default.nix b/pkgs/data/misc/dtv-scan-tables/default.nix
index 741823871f4a..1761f36c36c2 100644
--- a/pkgs/data/misc/dtv-scan-tables/default.nix
+++ b/pkgs/data/misc/dtv-scan-tables/default.nix
@@ -19,8 +19,8 @@ stdenv.mkDerivation rec {
     v4l-utils
   ];
 
-  installFlags = [
-    "DATADIR=$(out)"
+  makeFlags = [
+    "PREFIX=$(out)"
   ];
 
   meta = with lib; {
diff --git a/pkgs/servers/tvheadend/default.nix b/pkgs/servers/tvheadend/default.nix
index 72945ffaedbb..833d31de4013 100644
--- a/pkgs/servers/tvheadend/default.nix
+++ b/pkgs/servers/tvheadend/default.nix
@@ -105,7 +105,7 @@ in stdenv.mkDerivation {
       --replace /usr/bin/tar ${gnutar}/bin/tar
 
     substituteInPlace src/input/mpegts/scanfile.c \
-      --replace /usr/share/dvb ${dtv-scan-tables}/dvbv5
+      --replace /usr/share/dvb ${dtv-scan-tables}/share/dvbv5
 
     # the version detection script `support/version` reads this file if it
     # exists, so let's just use that
