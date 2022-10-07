From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 5.7.18, nixos/firefly-iii: init
Date: Fri, 07 Oct 2022 07:08:45 +0000
Message-ID: <184362.rc989749836@nixpkgs.nixlore.dev>
In-Reply-To: <184362.patch.3eed576c84f9@nixpkgs.nixlore.dev>
References: <184362@nixpkgs.nixlore.dev> <184362.patch.3eed576c84f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184362#discussion_r989749836
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii.nix b/nixos/modules/services/web-apps/firefly-iii.nix
> @@ -0,0 +1,438 @@
> [...]
> +      example = "/run/keys/firefly-iii-appkey";
> +      type = types.path;
> +    };
> +
> +    # PHP
> +    poolConfig = mkOption {
> +      type = with types; attrsOf (oneOf [ str int bool ]);
> +      default = {

It might be a good idea to add the following lines to the default `poolConfig`:

```
"listen.owner" = "nginx";
"listen.group" = "nginx";
"listen.mode" = "0600";
```
