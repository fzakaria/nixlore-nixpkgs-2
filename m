From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sun, 12 Jul 2020 20:23:56 +0000
Message-ID: <89572.rc453359473@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc453341381@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc453341381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r453359473
X-GitHub-Login: rissson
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

Those top-level attributes indeed are stable and have different types. That's why I chose to explicitly define them.
