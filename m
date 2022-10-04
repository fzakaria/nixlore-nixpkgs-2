From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firewall: move rpfilter to mangle.PREROUTING to fix conntrack
Date: Tue, 04 Oct 2022 14:34:23 +0000
Message-ID: <110197.rc986949576@nixpkgs.nixlore.dev>
In-Reply-To: <110197.patch.a1e9f1e03656@nixpkgs.nixlore.dev>
References: <110197@nixpkgs.nixlore.dev> <110197.patch.a1e9f1e03656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110197#discussion_r986949576
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -109,28 +109,28 @@ let
> [...]
> -    ip46tables -t raw -X nixos-fw-rpfilter 2> /dev/null || true
> +    ip46tables -t mangle -D PREROUTING -j nixos-fw-rpfilter 2> /dev/null || true
> +    ip46tables -t mangle -F nixos-fw-rpfilter 2> /dev/null || true
> +    ip46tables -t mangle -X nixos-fw-rpfilter 2> /dev/null || true
>  
>      ${optionalString (kernelHasRPFilter && (cfg.checkReversePath != false)) ''
>        # Perform a reverse-path test to refuse spoofers
>        # For now, we just drop, as the raw table doesn't have a log-refuse yet

`raw` should be changed to `mangle` here and in the big comment at the top of the file.
