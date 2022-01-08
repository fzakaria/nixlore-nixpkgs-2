From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtr-exporter: init at 0.1.0 (3ce854a5)
Date: Sat, 08 Jan 2022 15:26:26 +0000
Message-ID: <153987.rc780678346@nixpkgs.nixlore.dev>
In-Reply-To: <153987.rc780676852@nixpkgs.nixlore.dev>
References: <153987@nixpkgs.nixlore.dev> <153987.rc780676852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153987#discussion_r780678346
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mtr-exporter.nix b/nixos/modules/services/networking/mtr-exporter.nix
> @@ -0,0 +1,79 @@
> [...]
> +          description = "WHich MTR package to use.";
> +        };
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.mtr-exporter = {

There's a lot of settings that people add to services in the "hardening" section.

Maybe it would make sense to provide a stock hardened service template or something like that which defaults to those.
