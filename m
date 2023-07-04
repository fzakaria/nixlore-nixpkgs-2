From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxd: enable support for experimental LXD UI
Date: Tue, 04 Jul 2023 15:16:43 +0000
Message-ID: <241314.rc1252157073@nixpkgs.nixlore.dev>
In-Reply-To: <241314.rc1251292676@nixpkgs.nixlore.dev>
References: <241314@nixpkgs.nixlore.dev> <241314.rc1251292676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241314#discussion_r1252157073
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/ui.nix b/pkgs/tools/admin/lxd/ui.nix
> @@ -0,0 +1,42 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "canonical";
> +    repo = "lxd-ui";
> +    rev = "c2e819a027d440cbb1cb9d450aad280dde68e231";
> +    sha256 = "sha256-lEzGACSv6CpxnfkOcsdPrH6KRKDkoKv63m8Gsodk8uc=";
> +  };
> +
> +  packageJSON = ./package.json;

The default is already to read this file from `src`, which seems much better to me than copying it into nixpkgs. https://github.com/NixOS/nixpkgs/blob/5aac3cc9ef7304a5cdccba49fb174090ad2636a4/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix#L252
