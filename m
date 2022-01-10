From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/teleport: init + tests
Date: Mon, 10 Jan 2022 12:50:46 +0000
Message-ID: <153825.rc781164051@nixpkgs.nixlore.dev>
In-Reply-To: <153825.rc780938131@nixpkgs.nixlore.dev>
References: <153825@nixpkgs.nixlore.dev> <153825.rc780938131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153825#discussion_r781164051
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +    systemd.services.teleport = {
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      serviceConfig = {
> +        ExecStart = "${pkgs.teleport}/bin/teleport start" +
> +          optionalString (length cmdlineArgs != 0) (" \\\n  " +
> +            concatMapStringsSep " \\\n  " builtins.toJSON cmdlineArgs);

I'm going to replace this with: 
```nix
        ExecStart = ''${pkgs.teleport}/bin/teleport start \
          --pid-file=${pidFilePath} \
          ${optionalString cfg.debug.enable "--debug"} \
          ${optionalString cfg.diag.enable "--diag-addr=${cfg.diag.addr}:${toString cfg.diag.port}"} \
          ${optionalString (cfg.settings != { }) "--config=${settingsYaml.generate "teleport.yaml" cfg.settings}"} \
          ${cfg.extraOpts}
        '';
```
