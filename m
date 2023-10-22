From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkDerivation, bintools-wrapper: move `defaultHardeningFlags` determination to `bintools-wrapper`
Date: Sun, 22 Oct 2023 07:49:42 +0000
Message-ID: <259070.rc1367856230@nixpkgs.nixlore.dev>
In-Reply-To: <259070.patch.1a5bd697adec@nixpkgs.nixlore.dev>
References: <259070@nixpkgs.nixlore.dev> <259070.patch.1a5bd697adec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259070#discussion_r1367856230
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

Ugh, this means that changing `bintools-wrapper.passthru.defaultHardeningFlags` triggers a full rebuild of everything -- from `gcc` on up.

Could we move this defaulting logic out of bash code and into Nix code so this doesn't happen?
