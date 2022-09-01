From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gemstash: init module
Date: Thu, 01 Sep 2022 22:15:03 +0000
Message-ID: <186076.rc961144571@nixpkgs.nixlore.dev>
In-Reply-To: <186076.patch.70073985ae85@nixpkgs.nixlore.dev>
References: <186076@nixpkgs.nixlore.dev> <186076.patch.70073985ae85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186076#discussion_r961144571
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/gemstash.nix b/nixos/modules/services/development/gemstash.nix
> @@ -0,0 +1,110 @@
> [...]
> +          isSystemUser = true;
> +        };
> +        groups.gemstash = { };
> +      };
> +
> +      services.gemstash.settings = {};
> +
> +      environment.etc."gemstash.yaml".source =

Is it necessary to have a `/etc/gemstash.yaml` or is it for simplicity?
Otherwise, it would be good to inline the file `${settingsFormat.generate "gemstash.yaml" (prefixColon cfg.settings)}` in the `ExecStart`.
