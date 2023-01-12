From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudlog: init at 2.3
Date: Thu, 12 Jan 2023 22:28:49 +0000
Message-ID: <208712.rc1068732416@nixpkgs.nixlore.dev>
In-Reply-To: <208712.rc1064216463@nixpkgs.nixlore.dev>
References: <208712@nixpkgs.nixlore.dev> <208712.rc1064216463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208712#discussion_r1068732416
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cloudlog.nix b/nixos/modules/services/web-apps/cloudlog.nix
> @@ -0,0 +1,395 @@
> [...]
> +                                            else "false")
> +            else (if typeOf value == "list" then listToString value
> +                  else toString value));
> +    cfgOptions = concatStringsSep "\n"
> +      (map (n: let
> +        value = cfg.settings."${n}";
> +      in "$config['${n}'] = ${valueToString value};")
> +        (attrNames cfg.settings));

It is a php file. I've simplified this so that we use specific options to set the minimum required configuration, and added an extraConfig option that allows users to enter php config directly.
