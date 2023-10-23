From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkDerivation, bintools-wrapper: move `defaultHardeningFlags` determination to `bintools-wrapper`
Date: Mon, 23 Oct 2023 18:17:00 +0000
Message-ID: <259070.rc1369081034@nixpkgs.nixlore.dev>
In-Reply-To: <259070.rc1367856230@nixpkgs.nixlore.dev>
References: <259070@nixpkgs.nixlore.dev> <259070.rc1367856230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259070#discussion_r1369081034
X-GitHub-Login: risicle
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

If you wanted to avoid rebuilds you could always set up a cross-environment I guess, a la `pkgsStatic`
