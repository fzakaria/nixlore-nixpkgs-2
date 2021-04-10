From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam-packages: init elixir_ls 0.7.0
Date: Sat, 10 Apr 2021 14:49:41 +0000
Message-ID: <118950.rc611053906@nixpkgs.nixlore.dev>
In-Reply-To: <118950.rc611050413@nixpkgs.nixlore.dev>
References: <118950@nixpkgs.nixlore.dev> <118950.rc611050413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118950#discussion_r611053906
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/elixir_ls.nix b/pkgs/development/beam-modules/elixir_ls.nix
> @@ -0,0 +1,69 @@
> [...]
> +in
> +
> +mixRelease {
> +  inherit pname version src mixDeps;
> +
> +  # elixir_ls is an umbrella app
> +  # override configurePhase to not skip umbrella children
> +  configurePhase = ''

I'm not sure I understand this one.
Elixir Language Server is supposed to be a package and not a module, so I don't think we need to add pre and post hooks.
Let me know if I misunderstood something.
