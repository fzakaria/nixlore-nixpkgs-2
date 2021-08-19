From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colpack: refactor builder and build on darwin
Date: Thu, 19 Aug 2021 19:35:54 +0000
Message-ID: <134390.rc692425590@nixpkgs.nixlore.dev>
In-Reply-To: <134390.patch.50062cc371db@nixpkgs.nixlore.dev>
References: <134390@nixpkgs.nixlore.dev> <134390.patch.50062cc371db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134390#discussion_r692425590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/colpack/default.nix b/pkgs/applications/science/math/colpack/default.nix
> @@ -12,20 +12,32 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
> +
> +  postInstall = ''
> +    # Remove libtool archive
> +    rm $out/lib/*.la
> +
> +    # Remove compiled examples (Basic examples get compiled anyway)
> +    rm -rf $out/examples

```suggestion
    rm -r $out/examples
```
