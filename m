From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] edac-utils: unstable-2015-01-07 -> unstable-2023-01-30
Date: Sun, 05 May 2024 15:15:53 +0000
Message-ID: <234603.rc1590338262@nixpkgs.nixlore.dev>
In-Reply-To: <234603.patch.a2c17aa5d1fd@nixpkgs.nixlore.dev>
References: <234603@nixpkgs.nixlore.dev> <234603.patch.a2c17aa5d1fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234603#discussion_r1590338262
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/edac-utils/default.nix b/pkgs/os-specific/linux/edac-utils/default.nix
> @@ -1,32 +1,47 @@
> [...]
> +    perl
> +  ];
>  
> -  configureFlags = [
> -    "--sysconfdir=/etc"
> -    "--localstatedir=/var"
> +  buildInputs = [
> +    perl # for patchShebangsAuto

This doesn't sound right:

If it's for `patchShebangsAuto`, that runs in `fixupPhase`, so for that, the one in `nativeBuildInputs` would be enough.

Can we remove this one (but move the comment to the `perl` further up, and ideally also name at least one script inside the package for which `perl` is needed, so that it's clear that perl is used)?

If you want to make clear that `perl` is a runtime dependency, and thus keep it here, shouldn't we remove the one from `nativeBuildInputs`?
