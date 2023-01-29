From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Sun, 29 Jan 2023 18:13:31 +0000
Message-ID: <186484.rc1090024978@nixpkgs.nixlore.dev>
In-Reply-To: <186484.r1274201297@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev> <186484.r1274201297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#discussion_r1090024978
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/serenity/bootstrap-source/default.nix b/pkgs/os-specific/serenity/bootstrap-source/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  # Used for bootstrapping serenitylibc and other Serenity's Lib* libraries
> +  # Probably only needs to be bumped when something in nixpkgs requires newer libraries
> +  src = buildPackages.fetchFromGitHub {
> +    owner = "serenityos";
> +    repo = "serenity";
> +    rev = "c92e68da38dd7892a4afd6e44383cffcc188c46f";
> +    leaveDotGit = true;
> +    sha256 = "xYk3/VXtYiNmxrXidI5ql2xKkGFKN5NBCx/m3ZpySyo=";

I get a hash mismath for this.  Is there any way we could avoid needing `leaveDotGit`?  IIRC it's not entirely reproducible.
