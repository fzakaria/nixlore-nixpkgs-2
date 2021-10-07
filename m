From: "cleeyv" <cleeyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Jibri module
Date: Thu, 07 Oct 2021 20:19:14 +0000
Message-ID: <139948.rc724503208@nixpkgs.nixlore.dev>
In-Reply-To: <139948.rc719255561@nixpkgs.nixlore.dev>
References: <139948@nixpkgs.nixlore.dev> <139948.rc719255561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139948#discussion_r724503208
X-GitHub-Login: cleeyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jibri/default.nix b/nixos/modules/services/networking/jibri/default.nix
> @@ -0,0 +1,334 @@
> [...]
> +            '';
> +          };
> +        };
> +
> +        config =
> +          let
> +            nick = mkDefault (builtins.replaceStrings [ "." ] [ "-" ] (
> +              config.networking.hostName + optionalString (config.networking.domain != null) ".${config.networking.domain}"

`networking.fqdn` "will result in an evaluation error if...no domain is specified" whereas in the current version `networking.domain` is optional. I just commented out the domain config on my test server and it redeployed with no errors and seems to work fine, so making it hard requirement by changing this line to fqdn seems unnecessary.
