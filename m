From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Teleport SSH/PKI Cluster Module: Init
Date: Mon, 27 Jul 2020 21:10:30 +0000
Message-ID: <93836.rc461172070@nixpkgs.nixlore.dev>
In-Reply-To: <93836.rc460573860@nixpkgs.nixlore.dev>
References: <93836@nixpkgs.nixlore.dev> <93836.rc460573860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93836#discussion_r461172070
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
> @@ -0,0 +1,76 @@
> [...]
> +          teleport.yml.
> +        '';
> +      };
> +    };
> +  };
> +
> +    config = mkIf cfg.enable {
> +      systemd.services.teleport = {

```
[Unit]
Description=Teleport SSH Service
After=network.target

[Service]
Type=simple
Restart=on-failure
ExecStart=/usr/local/bin/teleport start --config=/etc/teleport.yaml --pid-file=/run/teleport.pid
ExecReload=/bin/kill -HUP $MAINPID
PIDFile=/run/teleport.pid

[Install]
WantedBy=multi-user.target
```
- the lack of an `ExecReload`
- not specifying `--pid-file` in the `ExecStart`

Additionally you should specify `/run` instead of `/var/run`. See https://unix.stackexchange.com/questions/175345/difference-between-run-and-var-run for details.
