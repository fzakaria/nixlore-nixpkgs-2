From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blisp: init at 0.0.4
Date: Fri, 14 Jul 2023 06:03:15 +0000
Message-ID: <227474.rc1263330103@nixpkgs.nixlore.dev>
In-Reply-To: <227474.patch.2bc26c6c886e@nixpkgs.nixlore.dev>
References: <227474@nixpkgs.nixlore.dev> <227474.patch.2bc26c6c886e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227474#discussion_r1263330103
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/blisp/default.nix b/pkgs/development/tools/misc/blisp/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    sha256 = "sha256-m2ETPugSqOVrYNWLYwY5xYuReBImUyfm4jTyAoaqS0k=";
> +  };
> +
> +  nativeBuildInputs = [cmake];
> +
> +  cmakeFlags = ["-DBLISP_BUILD_CLI=ON"];
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [IOKit];

```suggestion
  buildInputs = lib.optionals stdenv.isDarwin [ IOKit ];
```
