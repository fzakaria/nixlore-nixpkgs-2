From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add 'cookbook', a simple recipe hoster
Date: Fri, 13 Jan 2023 15:35:53 +0000
Message-ID: <209725.rc1069601409@nixpkgs.nixlore.dev>
In-Reply-To: <209725.rc1064311734@nixpkgs.nixlore.dev>
References: <209725@nixpkgs.nixlore.dev> <209725.rc1064311734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209725#discussion_r1069601409
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cookbook.nix b/nixos/modules/services/web-apps/cookbook.nix
> @@ -0,0 +1,116 @@
> [...]
> +      recipes = mkOption {
> +        type = types.path;
> +        description = mdDoc "Path to the folder containing the recipes";
> +      };
> +      secret = mkOption {
> +        type = types.str;
> +        description = mdDoc "A random string used to sign session cookies (keep this secret).";
> +        example = "builtins.readFile .secrets/cookbook-secret";

[agenix](https://github.com/ryantm/agenix) is pretty nice, [sops-nix](https://github.com/Mic92/sops-nix) is kinda similar, and many others exist too. the wiki lists a few more options. if none works for you, you can always steal from them all to make a new one that does work ;)
