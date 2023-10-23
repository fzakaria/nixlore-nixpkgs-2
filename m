From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkDerivation, bintools-wrapper: move `defaultHardeningFlags` determination to `bintools-wrapper`
Date: Mon, 23 Oct 2023 08:58:53 +0000
Message-ID: <259070.rc1368343536@nixpkgs.nixlore.dev>
In-Reply-To: <259070.rc1367856230@nixpkgs.nixlore.dev>
References: <259070@nixpkgs.nixlore.dev> <259070.rc1367856230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259070#discussion_r1368343536
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/setup-hook.sh b/pkgs/build-support/bintools-wrapper/setup-hook.sh
> @@ -65,7 +65,7 @@ do
>  done
>  
>  # If unset, assume the default hardening flags.
> -: ${NIX_HARDENING_ENABLE="fortify stackprotector pic strictoverflow format relro bindnow"}
> +: ${NIX_HARDENING_ENABLE="@default_hardening_flags_str@"}

> If you're going to have the wrapper defaults synchronized with the `mkDerivation` defaults, you _have_ to generate a new `setup-hook.sh` when those defaults are updated.

I guess doing the defaulting in Nix code would only avoid rebuilds for derivations which *don't* use the defaults -- which is a small minority of the cases.

So yeah I guess it doesn't matter.
