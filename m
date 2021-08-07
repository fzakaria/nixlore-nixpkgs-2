From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mit-scheme: 10.1.10 -> 11.2
Date: Sat, 07 Aug 2021 17:32:20 +0000
Message-ID: <133017.rc684658403@nixpkgs.nixlore.dev>
In-Reply-To: <133017.patch.f047ae82cdac@nixpkgs.nixlore.dev>
References: <133017@nixpkgs.nixlore.dev> <133017.patch.f047ae82cdac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133017#discussion_r684658403
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mit-scheme/default.nix b/pkgs/development/compilers/mit-scheme/default.nix
> @@ -16,49 +17,55 @@ stdenv.mkDerivation {
> [...]
>    } else fetchurl {
>        url = "mirror://gnu/mit-scheme/stable.pkg/${version}/mit-scheme-${version}-x86-64.tar.gz";
> -      sha256 = "1rljv6iddrbssm91c0nn08myj92af36hkix88cc6qwq38xsxs52g";
> +      sha256 = "17822hs9y07vcviv2af17p3va7qh79dird49nj50bwi9rz64ia3w";
>      };
>  
> -  buildInputs = if enableX11 then [xlibsWrapper] else [];
> +  buildInputs = [ ncurses ] ++ (if enableX11 then [xlibsWrapper] else []);

```suggestion
  buildInputs = [ ncurses ] ++ lib.optional enableX11 xlibsWrapper;
```
