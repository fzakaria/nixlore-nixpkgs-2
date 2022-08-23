From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: 0.3.6 -> 0.3.16
Date: Tue, 23 Aug 2022 17:15:32 +0000
Message-ID: <183051.rc952913568@nixpkgs.nixlore.dev>
In-Reply-To: <183051.patch.6bff360532ce@nixpkgs.nixlore.dev>
References: <183051@nixpkgs.nixlore.dev> <183051.patch.6bff360532ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183051#discussion_r952913568
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -17,97 +17,96 @@
> [...]
> -    absl-py
> -    numpy
> -    opt-einsum
> -    scipy
> -    typing-extensions
> -  ];
> +    # tests have dependency cycle: jax -> etils -> jax
> +    doCheck = false;

We should really keep the jax test suite running. That may mean breaking the dependency cycle at etils, but the JAX test suite is comprehensive and important to get right.
