From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add 'cookbook', a simple recipe hoster
Date: Mon, 09 Jan 2023 06:22:59 +0000
Message-ID: <209725.rc1064311734@nixpkgs.nixlore.dev>
In-Reply-To: <209725.patch.e01bab08ad7a@nixpkgs.nixlore.dev>
References: <209725@nixpkgs.nixlore.dev> <209725.patch.e01bab08ad7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209725#discussion_r1064311734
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

that's not a great example since it won't be kept secret (being dumped into the store after being read). better to have this as type `path` and read the file during service startup (which also integrates much better with secret services such as agenix, and can still have its secret dumped into the store if so desired)
