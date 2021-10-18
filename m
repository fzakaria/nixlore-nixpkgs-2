From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: replace youtube-dl with yt-dlp
Date: Mon, 18 Oct 2021 00:18:53 +0000
Message-ID: <142033.rc730502186@nixpkgs.nixlore.dev>
In-Reply-To: <142033.patch.f54b11788f58@nixpkgs.nixlore.dev>
References: <142033@nixpkgs.nixlore.dev> <142033.patch.f54b11788f58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142033#discussion_r730502186
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26486,7 +26486,7 @@ with pkgs;
>    };
>  
>    # Wraps without trigerring a rebuild
> -  wrapMpv = callPackage ../applications/video/mpv/wrapper.nix { };
> +  wrapMpv = callPackage ../applications/video/mpv/wrapper.nix { youtube-dl = yt-dlp.override { withAlias = true; }; };

mpv upstream will actually use yt-dlp if it discovers it, but it hasn't made it into a release yet.  I'm worried that if we take the approach in this PR, we'll forget to clean it up when that new mpv is released (especially because `withAlias` is a big hack).

I think it would be more future-proof to change the wrapper to know about yt-dlp instead of youtube-dl, and then either

- backport https://github.com/mpv-player/mpv/commit/cc4ada655aae06218b900bb434e3521566394cde
- set `ytdl_path` in the wrapper

The latter is simpler, but would need cleanup next mpv release.  In the former case, the patch would start failing to apply, so it would be obvious it would need to be removed.
