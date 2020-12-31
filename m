From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] treewide: cmake buildInputs to nativeBuildInputs, minor cleanups
Date: Thu, 31 Dec 2020 14:46:05 +0000
Message-ID: <108022.rc550497319@nixpkgs.nixlore.dev>
In-Reply-To: <108022.patch.b04fc593e7b5@nixpkgs.nixlore.dev>
References: <108022@nixpkgs.nixlore.dev> <108022.patch.b04fc593e7b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108022#discussion_r550497319
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/lean2/default.nix b/pkgs/applications/science/logic/lean2/default.nix
> @@ -12,8 +12,8 @@ stdenv.mkDerivation {
>      sha256 = "1xv3j487zhh1zf2b4v19xzw63s2sgjhg8d62a0kxxyknfmdf3khl";
>    };
>  
> -  buildInputs = [ gmp mpfr cmake python gperftools ninja makeWrapper ];
> -  enableParallelBuilding = true;
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ gmp mpfr python gperftools ninja makeWrapper ];

```suggestion
  nativeBuildInputs = [ cmake makeWrapper ninja ];
  buildInputs = [ gmp mpfr python gperftools ];
```
