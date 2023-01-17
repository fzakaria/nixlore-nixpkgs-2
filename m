From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/goeland: init
Date: Tue, 17 Jan 2023 01:12:28 +0000
Message-ID: <206099.rc1071658690@nixpkgs.nixlore.dev>
In-Reply-To: <206099.patch.dbbb062d479e@nixpkgs.nixlore.dev>
References: <206099@nixpkgs.nixlore.dev> <206099.patch.dbbb062d479e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206099#discussion_r1071658690
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/goeland.nix b/nixos/modules/services/mail/goeland.nix
> @@ -0,0 +1,59 @@
> [...]
> +    systemd.services.goeland = {
> +      serviceConfig = let confFile = tomlFormat.generate "config.toml" cfg.settings; in {
> +        ExecStart = "${pkgs.goeland}/bin/goeland run -c ${confFile}";
> +        User = "goeland";
> +        Group = "goeland";
> +        StateDirectory = "goeland";
> +        StateDirectoryMode = "0750";
> +      };

```suggestion
      serviceConfig = let confFile = tomlFormat.generate "config.toml" cfg.settings; in mkMerge [
        {
          ExecStart = "${pkgs.goeland}/bin/goeland run -c ${confFile}";
          User = "goeland";
          Group = "goeland";
        }
        (mkIf (cfg.stateDir == "/var/lib/goeland") {
          StateDirectory = "goeland";
          StateDirectoryMode = "0750";
        })
      ];
```
