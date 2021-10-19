From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jami: init 20211005.2.251ac7d
Date: Tue, 19 Oct 2021 11:59:43 +0000
Message-ID: <141264.rc731788295@nixpkgs.nixlore.dev>
In-Reply-To: <141264.rc731777655@nixpkgs.nixlore.dev>
References: <141264@nixpkgs.nixlore.dev> <141264.rc731777655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141264#discussion_r731788295
X-GitHub-Login: linsui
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

I guess only the path is evaluted so this works. Do you mean that I put part of the update.sh into `postPatch` and apply patches manully? Not sure if it helps but it should be pretty easy.
