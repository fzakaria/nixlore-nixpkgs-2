From: "catouc" <catouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-plugin-docs: init at v0.16.0
Date: Wed, 27 Sep 2023 14:33:46 +0000
Message-ID: <249387.rc1338712617@nixpkgs.nixlore.dev>
In-Reply-To: <249387.rc1338089778@nixpkgs.nixlore.dev>
References: <249387@nixpkgs.nixlore.dev> <249387.rc1338089778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249387#discussion_r1338712617
X-GitHub-Login: catouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/terraform-plugin-docs/default.nix b/pkgs/development/tools/misc/terraform-plugin-docs/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${version}"
> +    "-X main.commit=${src.rev}"
> +    "-linkmode external"
> +    "-extldflags '-static -L${musl}/lib'"
> +  ];

This is fairly straight from https://nixos.wiki/wiki/Go to ensure statically compiling works without issues. Seemingly glibc doesn't like static linking as much:

>Linking against glibc.static does not really work because glibc does not really like static linking. You get a warning like warning: Using 'getaddrinfo' in statically linked applications requires at runtime the shared libraries from the glibc version used for linking. To really create a static build, use musl.
