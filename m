From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] beets: remove Google Play Music support
Date: Sat, 06 Mar 2021 08:22:21 +0000
Message-ID: <115239.patch.46aeb3a48dae@nixpkgs.nixlore.dev>
In-Reply-To: <115239@nixpkgs.nixlore.dev>
References: <115239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115239/commits/46aeb3a48dae283c319979e976871f976ac3c870
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
index 2be0b1bc76f6..5cae647cf8f7 100644
--- a/pkgs/tools/audio/beets/default.nix
+++ b/pkgs/tools/audio/beets/default.nix
@@ -16,7 +16,6 @@
 , enableDiscogs          ? true
 , enableEmbyupdate       ? true
 , enableFetchart         ? true
-, enableGmusic           ? true
 , enableKeyfinder        ? true, keyfinder-cli
 , enableKodiupdate       ? true
 , enableLastfm           ? true
@@ -54,7 +53,6 @@ let
     discogs = enableDiscogs;
     embyupdate = enableEmbyupdate;
     fetchart = enableFetchart;
-    gmusic = enableGmusic;
     keyfinder = enableKeyfinder;
     kodiupdate = enableKodiupdate;
     lastgenre = enableLastfm;
@@ -144,7 +142,6 @@ in pythonPackages.buildPythonApplication rec {
     ++ lib.optional enableCheck         beetsExternalPlugins.check
     ++ lib.optional enableConvert       ffmpeg
     ++ lib.optional enableDiscogs       pythonPackages.discogs_client
-    ++ lib.optional enableGmusic        pythonPackages.gmusicapi
     ++ lib.optional enableKeyfinder     keyfinder-cli
     ++ lib.optional enableLastfm        pythonPackages.pylast
     ++ lib.optional enableMpd           pythonPackages.mpd2
@@ -209,6 +206,9 @@ in pythonPackages.buildPythonApplication rec {
     echo echo completion tests passed > test/rsrc/test_completion.sh
 
     sed -i -e 's/len(mf.images)/0/' test/test_zero.py
+
+    # Google Play Music was discontinued
+    rm -r beetsplug/gmusic.py
   '';
 
   postInstall = ''
