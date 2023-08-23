From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hddfancontrol: init at 1.5.1 (plus nixos module)
Date: Wed, 23 Aug 2023 08:01:04 +0000
Message-ID: <239801.rc1302636459@nixpkgs.nixlore.dev>
In-Reply-To: <239801.patch.12b3178bd22e@nixpkgs.nixlore.dev>
References: <239801@nixpkgs.nixlore.dev> <239801.patch.12b3178bd22e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239801#discussion_r1302636459
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/hddfancontrol.nix b/nixos/modules/services/hardware/hddfancontrol.nix
> @@ -0,0 +1,64 @@
> [...]
> +      type = types.str;
> +      default = "";
> +      description = ''
> +        Extra commandline arguments for hddfancontrol
> +      '';
> +      example = "--pwm-start-value 32 --pwm-stop-value 0 --spin-down-time 900";
> +    };
> +  };

I think it would be useful if you were allowed to specify these as a list. That seems to be [the most common way to make `extraArgs`](https://search.nixos.org/options?channel=23.05&from=0&size=50&sort=relevance&type=packages&query=extraArgs), although it varies a bit
