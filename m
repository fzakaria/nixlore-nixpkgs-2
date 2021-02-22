From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Mon, 22 Feb 2021 15:28:09 +0000
Message-ID: <113244.rc580341107@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.6c4a9c6c6eec@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.6c4a9c6c6eec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r580341107
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -56,6 +67,13 @@ in
>        '';
>      };
>  
> +    hostName = mkOption {
> +      type = types.str;
> +      description = ''

I think it needs a `default` value. I use `"code.${config.networking.domain}"` instead of `"hub.${cfg.hostName}"` so I don't use the same subdomain for these services, and define my own nginx configs for them, but this option still needs to be defined as it is.
