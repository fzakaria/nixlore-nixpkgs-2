From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] php: Update extensions and packages
Date: Sat, 05 Feb 2022 22:39:04 +0000
Message-ID: <158098.rc800106136@nixpkgs.nixlore.dev>
In-Reply-To: <158098.patch.58dc187fcdaf@nixpkgs.nixlore.dev>
References: <158098@nixpkgs.nixlore.dev> <158098.patch.58dc187fcdaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158098#discussion_r800106136
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/php-parallel-lint/default.nix b/pkgs/development/php-packages/php-parallel-lint/default.nix
> @@ -1,40 +1,31 @@
> [...]
> -  ];
> +  dontUnpack = true;
>  
> -  buildPhase = ''
> -    composer dump-autoload
> -    box build
> -  '';
> +  nativeBuildInputs = [ makeWrapper ];

I prefer building from source here since it is more flexible (allows patching), as well as allows us to bypass issues like https://github.com/fossar/nix-phps/pull/47#issuecomment-960304075
