From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level/release-haskell.nix: add agda packages and test to jobset
Date: Thu, 22 Jul 2021 13:51:34 +0000
Message-ID: <130263.rc674815178@nixpkgs.nixlore.dev>
In-Reply-To: <130263.rc674806640@nixpkgs.nixlore.dev>
References: <130263@nixpkgs.nixlore.dev> <130263.rc674806640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130263#discussion_r674815178
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/iowa-stdlib/default.nix b/pkgs/development/libraries/agda/iowa-stdlib/default.nix
> @@ -26,6 +26,8 @@ mkDerivation (rec {
>      platforms = lib.platforms.unix;
>      # broken since Agda 2.6.1
>      broken = true;
> +    # remove once unbroken
> +    hydraPlatforms = lib.platforms.none;

It may be. Since I've merged this in, I'll start a new evaluation on https://hydra.nixos.org/jobset/nixpkgs/haskell-updates.

Can you keep an eye on the `Evaluation Errors` tab over the next hour or so?  If there are additional evaluation errors for the agda-related packages, can you send PRs setting `hydraPlatforms` to `none`?

_edit_: Here is the evaluation: https://hydra.nixos.org/eval/1688315.  It looks like there were no new evaluations, but if you search for `agda`, you can see all of the agda-related jobs.  For those jobs that end up not working, ideally you should set `broken = true` and `hydraPlatforms = none`, since it cleans up our job list.
