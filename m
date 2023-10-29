From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js: module init, zwave-js-server: init at 1.33.0
Date: Sun, 29 Oct 2023 22:14:24 +0000
Message-ID: <230380.rc1375522531@nixpkgs.nixlore.dev>
In-Reply-To: <230380.rc1373895447@nixpkgs.nixlore.dev>
References: <230380@nixpkgs.nixlore.dev> <230380.rc1373895447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230380#discussion_r1375522531
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/zwave-js.nix b/nixos/modules/services/home-automation/zwave-js.nix
> @@ -0,0 +1,150 @@
> [...]
> +        assertion = cfg.mockDriver && cfg.serialPort == null || !cfg.mockDriver && cfg.serialPort != null;
> +        message = "The zwave-js-server module requires one of serialPort or mockDriver but not both";
> +      }
> +    ];
> +    systemd.services.zwave-js = let
> +      configFile = pkgs.writeText "zwave-js-config.json" (builtins.toJSON
> +        (recursiveUpdate defaultConfig cfg.settings)
> +      );

I've had a go at making this change, let me know what you think.
