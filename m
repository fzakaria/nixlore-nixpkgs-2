From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkDerivation, bintools-wrapper: move `defaultHardeningFlags` determination to `bintools-wrapper`
Date: Sun, 22 Oct 2023 11:06:45 +0000
Message-ID: <259070.rc1367884552@nixpkgs.nixlore.dev>
In-Reply-To: <259070.rc1367856230@nixpkgs.nixlore.dev>
References: <259070@nixpkgs.nixlore.dev> <259070.rc1367856230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259070#discussion_r1367884552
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

Well here's the fundamental tradeoff of single-sourcing the two defaults. If you're going to have the wrapper defaults synchronized with the `mkDerivation` defaults, you *have* to generate a new `setup-hook.sh` when those defaults are updated.

The only way I could think of avoiding this would be by passing the "defaults" to the wrapper at runtime through an env var - but that doesn't actually solve the problem, because we'd need defaults to fall back to when *that* env var weren't set (remember, wrapped CCs aren't just used for building nixpkgs packages, it's what a user gets when they ask for `nix-shell -p clang`, so perfectly likely to be called without the "expected" env vars)
