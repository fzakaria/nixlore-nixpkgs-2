From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zitadel: init at 2.37.2; nixos/zitadel: init
Date: Mon, 02 Oct 2023 17:50:51 +0000
Message-ID: <254896.rc1342985303@nixpkgs.nixlore.dev>
In-Reply-To: <254896.patch.d42213db1393@nixpkgs.nixlore.dev>
References: <254896@nixpkgs.nixlore.dev> <254896.patch.d42213db1393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254896#discussion_r1342985303
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/zitadel.nix b/nixos/modules/services/web-apps/zitadel.nix
> @@ -0,0 +1,223 @@
> [...]
> +        stepsFile = settingsFormat.generate "steps.yaml" cfg.steps;
> +
> +        args = builtins.concatStringsSep " " (lib.cli.toGNUCommandLine { } {
> +          config = cfg.extraSettingsPaths ++ [ configFile ];
> +          steps = cfg.extraStepsPaths ++ [ stepsFile ];
> +          masterkeyFile = cfg.masterKeyFile;
> +          inherit (cfg) tlsMode;
> +        });

```suggestion
        args = lib.cli.toGNUCommandLineShell { } {
          config = cfg.extraSettingsPaths ++ [ configFile ];
          steps = cfg.extraStepsPaths ++ [ stepsFile ];
          masterkeyFile = cfg.masterKeyFile;
          inherit (cfg) tlsMode;
        };
```
