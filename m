From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadaver: Fix building with current openssl
Date: Sun, 07 Mar 2021 13:51:27 +0000
Message-ID: <115329.rc589033512@nixpkgs.nixlore.dev>
In-Reply-To: <115329.patch.060efbe394e1@nixpkgs.nixlore.dev>
References: <115329@nixpkgs.nixlore.dev> <115329.patch.060efbe394e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115329#discussion_r589033512
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/cadaver/default.nix b/pkgs/tools/networking/cadaver/default.nix
> @@ -14,11 +14,15 @@ stdenv.mkDerivation rec {
> [...]
> +    ./configure.patch
>    ];
>  
>    configureFlags = [ "--with-ssl" "--with-readline" ];
>  
> -  buildInputs = [ openssl readline ];
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ neon readline zlib];

```suggestion
  buildInputs = [ neon readline zlib ];
```
