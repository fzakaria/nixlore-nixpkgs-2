From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtr-exporter: init at 0.1.0 (3ce854a5)
Date: Sat, 08 Jan 2022 12:14:10 +0000
Message-ID: <153987.rc780663485@nixpkgs.nixlore.dev>
In-Reply-To: <153987.r847148087@nixpkgs.nixlore.dev>
References: <153987@nixpkgs.nixlore.dev> <153987.r847148087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153987#discussion_r780663485
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mtr-exporter/mtr-exporter.nix b/nixos/modules/services/networking/mtr-exporter/mtr-exporter.nix
> @@ -0,0 +1,75 @@
> [...]
> +      enable = true;
> +      serviceConfig = {
> +        ExecStart = concatStringsSep " " ([
> +          "${cfg.package}/bin/mtr-exporter"
> +          "-mtr ${cfg.mtrPackage}/bin/mtr"
> +          "-schedule '@every ${toString cfg.interval}s'"
> +          "-bind ${cfg.address}:${toString cfg.port}"
> +        ] ++ [ "--" ] ++ cfg.mtrFlags ++ [ cfg.target ]);

systemd will expand %specifiers in `Exec*` lines, which can become confusing when user args are involved. maybe this is better?
```suggestion
      script = ''
        ${cfg.package}/bin/mtr-exporter \
          -mtr ${cfg.mtrPackage}/bin/mtr \
          -schedule '@every ${toString cfg.interval}s' \
          -bind ${escapeShellArg cfg.address}:${toString cfg.port} \
          -- \
          ${escapeShellArgs (cfg.mtrFlags ++ [ cfg.target ])}
      '';

      serviceConfig = {
```
