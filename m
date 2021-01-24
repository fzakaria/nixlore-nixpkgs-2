From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/nomad: enforce specific data_dir semantics
Date: Sun, 24 Jan 2021 00:33:04 +0000
Message-ID: <109768.rc563217728@nixpkgs.nixlore.dev>
In-Reply-To: <109768.rc559855560@nixpkgs.nixlore.dev>
References: <109768@nixpkgs.nixlore.dev> <109768.rc559855560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109768#discussion_r563217728
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -108,24 +108,25 @@ in
> [...]
> +          LimitNPROC = "infinity";
> +          OOMScoreAdjust = -1000;
> +          Restart = "on-failure";
> +          RestartSec = 2;
> +          # Agrees with the default `data_dir = "/var/lib/nomad"` in `settings` above.
> +          StateDirectory = "nomad";
> +          TasksMax = "infinity";
> +          User = optionalString cfg.dropPrivileges "nomad";

You're right @cpcloud. I must have been confused when I wrote that comment. In that case I *think* you should probably switch from `optionalString` on the value to `mkIf` around a block to make things more clear in the generate `.service` file. As in:
```
      serviceConfig = mkMerge [
        {
          ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
          ExecStart = "${cfg.package}/bin/nomad agent -config=/etc/nomad.json" +
            concatMapStrings (path: " -config=${path}") cfg.extraSettingsPaths;
          KillMode = "process";
          KillSignal = "SIGINT";
          LimitNOFILE = 65536;
          LimitNPROC = "infinity";
          OOMScoreAdjust = -1000;
          Restart = "on-failure";
          RestartSec = 2;
          TasksMax = "infinity";
        }
        (mkIf cfg.enableDocker {
          SupplementaryGroups = "docker"; # space-separated string
        })
        (mkIf (cfg.settings.data_dir == "/var/lib/nomad") {
          StateDirectory = "nomad";
        })
        (mkIf cfg.dropPrivileges {
          DynamicUser = true;
          User = "nomad";
        })
      ];
```

Or for more simplicity just drop `User` all together. It isn't **needed** with `DynamicUser = true;`.

Sorry for adding confusion :bow:
