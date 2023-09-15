From: "cdmistman" <cdmistman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: install completions
Date: Fri, 15 Sep 2023 13:19:15 +0000
Message-ID: <254162.rc1327279138@nixpkgs.nixlore.dev>
In-Reply-To: <254162.patch.f2278a8400ff@nixpkgs.nixlore.dev>
References: <254162@nixpkgs.nixlore.dev> <254162.patch.f2278a8400ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254162#discussion_r1327279138
X-GitHub-Login: cdmistman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -31,6 +32,19 @@ stdenvNoCC.mkDerivation rec {
> [...]
> +    completions_dir=$(mktemp -d)
> +
> +    SHELL="zsh" $out/bin/bun completions $completions_dir
> +    SHELL="fish" $out/bin/bun completions $completions_dir
> +
> +    installShellCompletion --name bun \
> +      --zsh $completions_dir/_bun \
> +      --fish $completions_dir/bun.fish

bun also has [bash completions](https://github.com/oven-sh/bun/blob/main/completions/bun.bash), can you add those too please?
