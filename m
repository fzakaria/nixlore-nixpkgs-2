From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: non-invasive fix for permanent disconnects on unstable network (e.g. laptops) from dyndns endpoints
Date: Tue, 27 Sep 2022 12:50:41 +0000
Message-ID: <140890.rc981198555@nixpkgs.nixlore.dev>
In-Reply-To: <140890.patch.82c5c3c9a9b5@nixpkgs.nixlore.dev>
References: <140890@nixpkgs.nixlore.dev> <140890.patch.82c5c3c9a9b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140890#discussion_r981198555
X-GitHub-Login: jian-lin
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

```suggestion
        type = with types; nullOr ints.positive;
```
