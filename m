From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] brscan5: init at 1.2.6-0
Date: Sat, 29 May 2021 01:24:33 +0000
Message-ID: <123426.rc641870516@nixpkgs.nixlore.dev>
In-Reply-To: <123426.rc641868254@nixpkgs.nixlore.dev>
References: <123426@nixpkgs.nixlore.dev> <123426.rc641868254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123426#discussion_r641870516
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/sane_extra_backends/brscan5.nix b/nixos/modules/services/hardware/sane_extra_backends/brscan5.nix
> @@ -0,0 +1,115 @@
> [...]
> +      description = ''
> +        The list of network devices that will be registered against the brscan5
> +        sane backend.
> +      '';
> +    };
> +  };
> +
> +  config = mkIf (config.hardware.sane.enable && cfg.enable) {

`.enable` covers installation without netDevices to make USB scanners work. I think it needs to stay.
