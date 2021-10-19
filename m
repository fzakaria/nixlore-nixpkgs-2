From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jami: init 20211005.2.251ac7d
Date: Tue, 19 Oct 2021 11:46:26 +0000
Message-ID: <141264.rc731777655@nixpkgs.nixlore.dev>
In-Reply-To: <141264.patch.6c7a6bf895f8@nixpkgs.nixlore.dev>
References: <141264@nixpkgs.nixlore.dev> <141264.patch.6c7a6bf895f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141264#discussion_r731777655
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/daemon.nix b/pkgs/applications/networking/instant-messengers/jami/daemon.nix
> @@ -0,0 +1,120 @@
> [...]
> +  readLinesToList = with builtins; file: filter (s: isString s && stringLength s > 0) (split "\n" (readFile file));
> +
> +  ffmpeg-jami = ffmpeg.overrideAttrs (old:
> +    let
> +      patch-src = src + "/daemon/contrib/src/ffmpeg/";
> +    in
> +    {
> +      patches = old.patches ++ (map (x: patch-src + x) (readLinesToList ./config/ffmpeg_patches));

Interestingly and surprisingly, it seems as if the _content_ of the patches _can_ be evaluated from `src`, but not the list of them (the `patches` attribute). I wonder, whether it'd be better to write a `postPatch` hook, instead of most of what's currently in `update.sh` script that will get the patches and the list of them from `src`. and execute `patch` by itself. Sorry @linsui for bouncing you from one thing to another, you've done great job so far, I'm only making a suggestion that will hopefully help the future maintenance of these packages.
