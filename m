From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Thu, 05 Nov 2020 10:55:14 +0000
Message-ID: <89572.rc517961864@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc471814710@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc471814710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r517961864
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -84,31 +161,82 @@ in
> [...]
> -        default = "";
> -        type = types.lines;
> -        description = ''
> -          Extra unbound config. See
> -          <citerefentry><refentrytitle>unbound.conf</refentrytitle><manvolnum>8
> -          </manvolnum></citerefentry>.
> +      settings = mkOption {
> +        type = with types; submodule settingsSubmodule;

I think this has been resolved by using a freeform submodule.
