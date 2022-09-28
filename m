From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 5.7.18, nixos/firefly-iii: init
Date: Wed, 28 Sep 2022 08:54:34 +0000
Message-ID: <184362.rc982134044@nixpkgs.nixlore.dev>
In-Reply-To: <184362.patch.3eed576c84f9@nixpkgs.nixlore.dev>
References: <184362@nixpkgs.nixlore.dev> <184362.patch.3eed576c84f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184362#discussion_r982134044
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii.nix b/nixos/modules/services/web-apps/firefly-iii.nix
> @@ -0,0 +1,438 @@
> [...]
> +        recursiveUpdate
> +          (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }) {}
> +      );
> +      default = {};
> +      example = literalExpression ''
> +        {
> +          serverAliases = [
> +            "firefly.''${config.networking.domain}"

```suggestion
            "firefly.''${cfg.hostname}"
```
