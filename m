From: "queezle42" <queezle42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/greetd: Add greetd module
Date: Fri, 02 Apr 2021 20:20:37 +0000
Message-ID: <118294.rc606405173@nixpkgs.nixlore.dev>
In-Reply-To: <118294.patch.5a17f82ff5f1@nixpkgs.nixlore.dev>
References: <118294@nixpkgs.nixlore.dev> <118294.patch.5a17f82ff5f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118294#discussion_r606405173
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/greetd.nix b/nixos/modules/services/display-managers/greetd.nix
> @@ -0,0 +1,104 @@
> [...]
> +        ExecStart = "${pkgs.greetd.greetd}/bin/greetd --config ${settingsFormat.generate "greetd.toml" cfg.settings}";
> +
> +        # Defaults from greetd upstream configuration
> +        IgnoreSIGPIPE = false;
> +        SendSIGHUP = true;
> +        TimeoutStopSec = "30s";
> +        KeyringMode = "shared";
> +      } // optionalAttrs cfg.restart {

I just remembered that https://github.com/NixOS/nixpkgs/pull/112819 was specifically for _this module_
