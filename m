From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: assert that publicHostKey is supported
Date: Sun, 09 Jul 2023 19:59:04 +0000
Message-ID: <158770.rc1257534339@nixpkgs.nixlore.dev>
In-Reply-To: <158770.patch.81c76e5f903c@nixpkgs.nixlore.dev>
References: <158770@nixpkgs.nixlore.dev> <158770.patch.81c76e5f903c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158770#discussion_r1257534339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -704,6 +706,12 @@ in
> [...]
>          }
> +        {
> +          assertion = any machineWithKey cfg.buildMachines -> isNixAtLeast "2.4pre";
> +          message = ''
> +            The nix.buildMachines.*.publicHostKey option only works with Nix >= 2.4.
> +          '';
> +        }
>        ];

```suggestion
      ] ++ lib.optional (isNixAtLeast "2.4pre") {
        assertion = any machineWithKey cfg.buildMachines;
        message = ''
          The nix.buildMachines.*.publicHostKey option only works with Nix >= 2.4.
        '';
      };
```
or maybe an apply function?
