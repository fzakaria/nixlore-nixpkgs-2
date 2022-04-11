From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin-ffmpeg: init at 4.4.1-4, use as default for jellyfin
Date: Mon, 11 Apr 2022 23:42:53 +0000
Message-ID: <151617.rc847822907@nixpkgs.nixlore.dev>
In-Reply-To: <151617.rc838006626@nixpkgs.nixlore.dev>
References: <151617@nixpkgs.nixlore.dev> <151617.rc838006626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151617#discussion_r847822907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
> @@ -0,0 +1,29 @@
> +{ ffmpeg, ffmpeg-full, fetchFromGitHub, lib }:
> +(ffmpeg-full.override { ffmpeg = ffmpeg; }).overrideAttrs (old: rec {

```suggestion
(ffmpeg-full.override { ffmpeg = ffmpeg_4; }).overrideAttrs (old: rec {
```
or keep it internal 
or just use ffmpeg_4 as input without any overrides.
