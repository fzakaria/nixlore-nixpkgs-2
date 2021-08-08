From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fnm: init at 1.26.0
Date: Sun, 08 Aug 2021 16:24:38 +0000
Message-ID: <130788.rc684798356@nixpkgs.nixlore.dev>
In-Reply-To: <130788.patch.5f88a593af19@nixpkgs.nixlore.dev>
References: <130788@nixpkgs.nixlore.dev> <130788.patch.5f88a593af19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130788#discussion_r684798356
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fnm/default.nix b/pkgs/development/tools/fnm/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-wKtgMUt7QquT6mS3AI+XrZqbJOZxj6jlJi+7uC9w7xU=";
> +  };
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  buildInputs = [ ] ++ lib.optionals stdenv.isDarwin [ Security ];

```suggestion
  buildInputs = lib.optionals stdenv.isDarwin [ Security ];
```
