From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Assemblers for 8-bit chips
Date: Sat, 11 Sep 2021 15:59:55 +0000
Message-ID: <137142.rc706629470@nixpkgs.nixlore.dev>
In-Reply-To: <137142.patch.ae19d5c68b9e@nixpkgs.nixlore.dev>
References: <137142@nixpkgs.nixlore.dev> <137142.patch.ae19d5c68b9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137142#discussion_r706629470
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/as31/default.nix b/pkgs/development/compilers/as31/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    # Check return value of getline in run.c
> +    ./0000-getline-break.patch
> +  ];
> +
> +  postPatch = ''
> +    # parser.c is generated from parser.y; it is better to generate it via bison
> +    # instead of using the prebuilt one, especially in x86_64
> +    rm -f as31/parser.c

The -f should be removed.
