From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add 'cookbook', a simple recipe hoster
Date: Mon, 09 Jan 2023 06:31:57 +0000
Message-ID: <209725.rc1064315219@nixpkgs.nixlore.dev>
In-Reply-To: <209725.patch.e01bab08ad7a@nixpkgs.nixlore.dev>
References: <209725@nixpkgs.nixlore.dev> <209725.patch.e01bab08ad7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209725#discussion_r1064315219
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cookbook.nix b/nixos/modules/services/web-apps/cookbook.nix
> @@ -0,0 +1,116 @@
> [...]
> +      description = mdDoc "Cookbook package used for the service.";
> +      default = pkgs.python3Packages.cookbook;
> +      defaultText = literalExpression "pkgs.python3Packages.cookbook";
> +    };
> +    group = mkOption {
> +      type = types.str;
> +      description = mdDoc "Unix group that owns the socket that nginx and uwsgi will communicate with";
> +      default = "www-data";

```suggestion
      default = "cookbook";
```
generic names could easily collide with other services, giving them more privileges. dynamic gid assignment means we don't have to stick to defaults quite as much :)
