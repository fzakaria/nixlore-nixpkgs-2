From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Mon, 17 Aug 2020 22:44:42 +0000
Message-ID: <89572.rc471814710@nixpkgs.nixlore.dev>
In-Reply-To: <89572.patch.52f673320339@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.patch.52f673320339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r471814710
X-GitHub-Login: infinisil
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

To allow arbitrary clauses you can use
```nix
{
  type = attrsOf (coercedTo settingsType singleton (listOf settingsType));
}
```

This will require some change to the string generator though.

If you wanna get super fancy you can even use the recently introduced freeform modules (#82743) to add specific type checking and docs to a subset of supported clauses: https://hydra.nixos.org/build/125503151/download/2/nixos/index.html#sec-freeform-modules. Not needed though
