From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jami: init 20211005.2.251ac7d
Date: Mon, 11 Oct 2021 16:09:03 +0000
Message-ID: <141264.rc726270470@nixpkgs.nixlore.dev>
In-Reply-To: <141264.patch.6c7a6bf895f8@nixpkgs.nixlore.dev>
References: <141264@nixpkgs.nixlore.dev> <141264.patch.6c7a6bf895f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141264#discussion_r726270470
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/daemon.nix b/pkgs/applications/networking/instant-messengers/jami/daemon.nix
> @@ -0,0 +1,143 @@
> [...]
> +, http-parser
> +}:
> +
> +rec {
> +  ffmpeg-jami = ffmpeg.overrideAttrs (old:
> +    with builtins; let
> +      patch-src = src + "/daemon/contrib/src/ffmpeg/";
> +      findArgs = regex: map head

As explained [here](https://github.com/linsui/nixpkgs/commit/9ed70481089d3893eb593863d0223e247ddead59#r57609864), this is called IFD - Import from derivation, because: The `src` attribute is a derivation and you evaluate a file (`rules.mak`) that the `src` attribute provides. This is forbidden on Hydra, it's why ofborg's evaluation fails, and it's considered bad practice. Read more at:

https://discourse.nixos.org/t/is-importing-a-derivation-from-another-repository-bad-practice/5016/4

You have many other attributes along the various expressions where you IFD. Ideally you should create an `update.sh` script that will download the patches to Nixpkgs similarly to how you download them here (and they will should tracked by git). Then, you will evaluate the patches with (e.g) `./ffmpeg-1.patch`. All other attributes should be updated by that `update.sh` script that will write them to a separate file (use `lib.fileContents`).
