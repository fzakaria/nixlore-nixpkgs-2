From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/teleport: init + tests
Date: Mon, 10 Jan 2022 14:57:00 +0000
Message-ID: <153825.rc781264787@nixpkgs.nixlore.dev>
In-Reply-To: <153825.patch.0806c2602a21@nixpkgs.nixlore.dev>
References: <153825@nixpkgs.nixlore.dev> <153825.patch.0806c2602a21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153825#discussion_r781264787
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
> @@ -0,0 +1,96 @@
> [...]
> +      serviceConfig = {
> +        ExecStart = ''${pkgs.teleport}/bin/teleport start \
> +          --pid-file=${pidFilePath} \
> +          ${optionalString cfg.debug.enable "--debug"} \
> +          ${optionalString cfg.diag.enable "--diag-addr=${cfg.diag.addr}:${toString cfg.diag.port}"} \
> +          ${optionalString (cfg.settings != { }) "--config=${settingsYaml.generate "teleport.yaml" cfg.settings}"} \
> +          ${cfg.extraOpts}
> +        '';

minor nitpick: this would be more readable as
```suggestion
        ExecStart = ''
          ${pkgs.teleport}/bin/teleport start \
            --pid-file=${pidFilePath} \
            ${optionalString cfg.debug.enable "--debug"} \
            ${optionalString cfg.diag.enable "--diag-addr=${cfg.diag.addr}:${toString cfg.diag.port}"} \
            ${optionalString (cfg.settings != { }) "--config=${settingsYaml.generate "teleport.yaml" cfg.settings}"} \
            ${cfg.extraOpts}
        '';
```
which would also insert fewer spaces into the generated directive. (an empty initial line in `''`-quoted strings is ignored completely)

less minor nitpick: this still subjects `extraOpts` to systemd command line expansion. if it's likely that `extraOpts` will never contain a `%`-specifier or `${name}` substrings we'll stop harking about that, but if those are likely in arguments this does need some escaping to not be surprising to users. (this also applies to lots of other services currently in nixpkgs and should be fixed treewide eventually)

otherwise LGTM
