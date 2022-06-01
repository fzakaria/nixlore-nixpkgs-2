From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] go-modules/packages: Run unit tests under subdirs
Date: Wed, 01 Jun 2022 01:43:27 +0000
Message-ID: <173702.rc886253272@nixpkgs.nixlore.dev>
In-Reply-To: <173702.rc886229447@nixpkgs.nixlore.dev>
References: <173702@nixpkgs.nixlore.dev> <173702.rc886229447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173702#discussion_r886253272
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/delve/default.nix b/pkgs/development/tools/delve/default.nix
> @@ -17,7 +17,20 @@ buildGoModule rec {
> [...]
>  
> -  checkFlags = [ "-short" ];
> +  preCheck = ''
> +    XDG_CONFIG_HOME=$(mktemp -d)
> +
> +    # The tests use -O0 which is not compatible with -D_FORTIFY_SOURCE.
> +    NIX_HARDENING_ENABLE=''${NIX_HARDENING_ENABLE/fortify/}
> +  '';

I do not understand how setting `disableHardening=fortify` environment variable in the wrapper achieved disabling fortify checks at runtime.

@Mic92 you added the wrapper exactly a year ago today. Can you help me understand how that work(s|ed)?
