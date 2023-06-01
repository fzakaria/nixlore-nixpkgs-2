From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache_datasketches: init at 1.6.0
Date: Thu, 01 Jun 2023 15:58:21 +0000
Message-ID: <234987.rc1213371815@nixpkgs.nixlore.dev>
In-Reply-To: <234987.rc1213236686@nixpkgs.nixlore.dev>
References: <234987@nixpkgs.nixlore.dev> <234987.rc1213236686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234987#discussion_r1213371815
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix b/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix
> @@ -0,0 +1,68 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner  = "apache";
> +    repo   = "datasketches-postgresql";
> +    rev    = "refs/tags/${finalAttrs.version}";
> +    hash = "sha256-sz94fIe7nyWhjiw8FAm6ZzVpB0sAK5YxUrtbaZt/guA=";
> +  };
> +
> +  buildInputs = [ postgresql gcc boost182 cpp_sources ];

I understand, but then in that case, it means that you should use `srcs` instead of `src`.
