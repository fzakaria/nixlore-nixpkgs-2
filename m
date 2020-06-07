From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sun, 07 Jun 2020 20:54:55 +0000
Message-ID: <89572.rc436400914@nixpkgs.nixlore.dev>
In-Reply-To: <89572.patch.52f673320339@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.patch.52f673320339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r436400914
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -6,41 +6,113 @@ let
> [...]
> -  '';
> +  settingsSubmodule = let
> +    validConfigTypes = with types; either int (either str (either bool float));
> +  in {
> +    options = {
> +      server = mkOption {
> +        type = with types; attrsOf (nullOr (either validConfigTypes (listOf validConfigTypes)));
> +        default = {

I don't think that this is a good solution here: when I e.g. define `settings.server.interface`, the `server:`-block will only have the `interface`-value, anything else is gone since this default-value has a lower priority than my own `settings.server`-declaration.

Instead, I'd recommend to do sth. like this in the module:

``` nix
{
  settings.server = {
    directory = mkDefault cfg.stateDir;
    /* and so on */
  };
}
```

With this approach, it's possible to define `settings` multiple times without loosing all defaults.

The default value for `directory` can be overriden in a config like this: `settings.server.directory = "/var/lib/alt-dir";`.
