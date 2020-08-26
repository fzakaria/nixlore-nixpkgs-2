From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncgopher: Init at 0.1.5
Date: Wed, 26 Aug 2020 21:17:20 +0000
Message-ID: <96372.rc477594744@nixpkgs.nixlore.dev>
In-Reply-To: <96372.patch.df3ddeee40d5@nixpkgs.nixlore.dev>
References: <96372@nixpkgs.nixlore.dev> <96372.patch.df3ddeee40d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96372#discussion_r477594744
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ncgopher/default.nix b/pkgs/applications/networking/ncgopher/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  verifyCargoDeps = true;
> +  
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [
> +    (lib.getDev ncurses6)
> +    openssl
> +    sqlite
> +  ];

unneeded, there's also some extraneous whitespace
```suggestion
  cargoSha256 = "12r4vgrg2bkr3p61yxcsg02kppg84vn956l0v1vb08i94rxzc8zk";

  nativeBuildInputs = [ pkg-config ];
  buildInputs = [
    ncurses6
    openssl
    sqlite
  ];
```
