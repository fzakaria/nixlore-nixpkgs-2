From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Tue, 26 Sep 2023 17:18:15 +0000
Message-ID: <254813.rc1337551412@nixpkgs.nixlore.dev>
In-Reply-To: <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1337551412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rosenpass.nix b/nixos/modules/services/networking/rosenpass.nix
> @@ -0,0 +1,220 @@
> [...]
> +              "pqpk:${settings.public_key}"
> +            ];
> +          };
> +
> +          # See <https://www.freedesktop.org/software/systemd/man/systemd.unit.html#Specifiers>
> +          environment.CONFIG = "%t/${serviceConfig.RuntimeDirectory}/config.toml";
> +
> +          preStart = "envsubst -i ${config} -o \"$CONFIG\"";

```suggestion
          preStart = "${lib.getExe envsubst} -i ${config} -o \"$CONFIG\"";
```
easy way to keep PATH cleaner
