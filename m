From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: Add rfc42 settings option
Date: Mon, 21 Aug 2023 17:59:06 +0000
Message-ID: <244626.rc1300467750@nixpkgs.nixlore.dev>
In-Reply-To: <244626.patch.c01874615be3@nixpkgs.nixlore.dev>
References: <244626@nixpkgs.nixlore.dev> <244626.patch.c01874615be3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244626#discussion_r1300467750
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -299,6 +304,17 @@ in
> [...]
> +      type = settingsFormat.type;
> +      default = {};
> +      description = lib.mdDoc ''
> +        Structured configuration for Caddy to generate a Caddy JSON configuration file.
> +        See <https://caddyserver.com/docs/json/> for available options.
> +        Incompatible with other `services.caddy.*` options. Changing this option from the default will override other options.
> +        For most applications using the other options, which generate a Caddyfile, is sufficient and should be preferred.
> +      '';

```suggestion
      description = lib.mdDoc ''
        Structured configuration for Caddy to generate a Caddy JSON configuration file.
        See <https://caddyserver.com/docs/json/> for available options.

        ::: {.warning}
        Using a [Caddyfile](https://caddyserver.com/docs/caddyfile) instead of a JSON config is highly recommended by upstream.
        There are only very few exception to this.

        Please use a Caddyfile via {option}`services.caddy.configFile`, {option}`services.caddy.virtualHosts` or
        {option}`services.caddy.extraConfig` with {option}`services.caddy.globalConfig` instead.
        :::

        ::: {.note}
        Takes presence over most `services.caddy.*` options, such as {option}`services.caddy.configFile` and {option}`services.caddy.virtualHosts`, if specified.
        :::
      '';
```
or something like that.
It should be crystal clear that this isn't the recommended way.
