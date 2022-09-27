From: "seb314" <seb314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: non-invasive fix for permanent disconnects on unstable network (e.g. laptops) from dyndns endpoints
Date: Tue, 27 Sep 2022 21:07:30 +0000
Message-ID: <140890.rc981715967@nixpkgs.nixlore.dev>
In-Reply-To: <140890.rc981198555@nixpkgs.nixlore.dev>
References: <140890@nixpkgs.nixlore.dev> <140890.rc981198555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140890#discussion_r981715967
X-GitHub-Login: seb314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -224,6 +224,21 @@ let
>          '';
>        };
>  
> +      dynamicEndpointRefreshRestartSeconds = mkOption {
> +        default = null;
> +        example = 5;
> +        type = with types; nullOr int;

thanks! applied the suggestion and changed to ints.unsigned, because `0` appears to be a valid and somewhat reasonable value too.
I left the other int untouched to keep this PR as small and non-controversial as possible...
