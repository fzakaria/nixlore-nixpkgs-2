From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: add support for libsrt
Date: Sun, 25 Apr 2021 04:37:33 +0000
Message-ID: <120577.c826252511@nixpkgs.nixlore.dev>
In-Reply-To: <120577@nixpkgs.nixlore.dev>
References: <120577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120577#issuecomment-826252511
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens Your flake builds without srt support as it uses ffmpeg_4, usage of it is what prompted me to go down the rabbit hole, recompiling with ffmpeg-full of course works.

[Here's some docs](https://obsproject.com/wiki/Streaming-With-SRT-Protocol) on how to use SRT in obs-studio if you'd like to play.

https://github.com/colemickens/nixpkgs-wayland/blob/f198492e2c92c3d2ecd821ffae636aa4073f01b2/flake.nix#L96-L97

```diff
diff --git a/flake.nix b/flake.nix
index 6f8bc47f..2638b52d 100644
--- a/flake.nix
+++ b/flake.nix
@@ -94,7 +94,7 @@
             i3status-rust    = prev.callPackage ./pkgs/i3status-rust {};
             neatvnc = prev.callPackage ./pkgs/neatvnc {};
             obs-studio = prev.libsForQt5.callPackage ./pkgs/obs-studio {
-              ffmpeg = prev.ffmpeg_4;
+              ffmpeg = prev.ffmpeg-full;
               vlc = prev.vlc;
             };
             wlfreerdp = prev.callPackage ./pkgs/wlfreerdp {

```
