From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bob: init at 0.5.3
Date: Wed, 07 Sep 2022 21:45:36 +0000
Message-ID: <189968.rc965327101@nixpkgs.nixlore.dev>
In-Reply-To: <189968.rc965322712@nixpkgs.nixlore.dev>
References: <189968@nixpkgs.nixlore.dev> <189968.rc965322712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189968#discussion_r965327101
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bob/default.nix b/pkgs/development/tools/build-managers/bob/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "benchkram";
> +    repo = pname;
> +    rev = "${version}";
> +    hash = "sha256-JG1fysCqqd/MwpNhKJwLr4cTGq4/88f9OMMapb+r3bc=";
> +  };
> +
> +  CGO_ENABLED = 0;
> +

I mean, apart from following what upstream [does](https://github.com/benchkram/bob/blob/main/.goreleaser.yml#L6). Upstream is interested in being able to distribute the pre-compiled binary to different Linux distros, but we are not necessarily into that, so I think it would be better to go with the default and remove this line.
