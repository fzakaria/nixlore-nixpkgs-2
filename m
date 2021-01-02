From: "Camille" <camille@airmail.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpd-small: remove mad from features
Date: Sat, 02 Jan 2021 15:46:00 +0000
Message-ID: <108232.patch.05f93d463004@nixpkgs.nixlore.dev>
In-Reply-To: <108232@nixpkgs.nixlore.dev>
References: <108232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108232/commits/05f93d463004c7bc8d9fb32949da7d2cb6a1e9d9
X-GitHub-Login: CamilleScholtz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this feature already gets enabled when the environment is not darwin (see line 202), keeping it in the 'standard features' breaks the build for darwin currently.
---
 pkgs/servers/mpd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
index c403d160e2bc..6b7cdc6a3a2d 100644
--- a/pkgs/servers/mpd/default.nix
+++ b/pkgs/servers/mpd/default.nix
@@ -190,7 +190,7 @@ in
   mpd = run { };
   mpd-small = run { features = [
     "webdav" "curl" "mms" "bzip2" "zzip"
-    "audiofile" "faad" "flac" "gme" "mad"
+    "audiofile" "faad" "flac" "gme"
     "mpg123" "opus" "vorbis" "vorbisenc"
     "lame" "libsamplerate" "shout"
     "libmpdclient" "id3tag" "expat" "pcre"
