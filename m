From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: fix static build
Date: Fri, 26 Nov 2021 15:05:43 +0000
Message-ID: <147429.rc757569605@nixpkgs.nixlore.dev>
In-Reply-To: <147429.rc757160172@nixpkgs.nixlore.dev>
References: <147429@nixpkgs.nixlore.dev> <147429.rc757160172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147429#discussion_r757569605
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/util-linux/default.nix b/pkgs/os-specific/linux/util-linux/default.nix
> @@ -72,4 +76,6 @@ stdenv.mkDerivation rec {
>      platforms = platforms.linux;
>      priority = 6; # lower priority than coreutils ("kill") and shadow ("login" etc.) packages
>    };
> -}
> +} // lib.optionalAttrs stdenv.hostPlatform.isStatic {
> +  NIX_CFLAGS_LINK = "-laudit";

> Fixed, should I rebase to staging ?

Yes please.
