From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextdns: add package override option
Date: Wed, 16 Dec 2020 09:57:33 +0000
Message-ID: <107005.rc544163327@nixpkgs.nixlore.dev>
In-Reply-To: <107005.rc544156162@nixpkgs.nixlore.dev>
References: <107005@nixpkgs.nixlore.dev> <107005.rc544156162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107005#discussion_r544163327
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nextdns.nix b/nixos/modules/services/networking/nextdns.nix
> @@ -12,6 +12,13 @@ in {
>          default = false;
>          description = "Whether to enable the NextDNS DNS/53 to DoH Proxy service.";
>        };
> +      package = mkOption {
> +        default = pkgs.nextdns;
> +        defaultText = "pkgs.nextdns";
> +        example = "pkgs.nextdns";

This new example makes me think what you're really looking for is overlays, not a `package` option :thinking:
