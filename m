From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add 'cookbook', a simple recipe hoster
Date: Fri, 13 Jan 2023 15:32:31 +0000
Message-ID: <209725.rc1069597573@nixpkgs.nixlore.dev>
In-Reply-To: <209725.rc1064311734@nixpkgs.nixlore.dev>
References: <209725@nixpkgs.nixlore.dev> <209725.rc1064311734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209725#discussion_r1069597573
X-GitHub-Login: strangeglyph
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

Good point, thanks for the tip. I am still unsure about how to handle secrets with nix.
