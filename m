From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitscheme: use texinfo6
Date: Tue, 09 May 2023 13:18:41 +0000
Message-ID: <230642.rc1188586614@nixpkgs.nixlore.dev>
In-Reply-To: <230642.patch.44591b6e8ac0@nixpkgs.nixlore.dev>
References: <230642@nixpkgs.nixlore.dev> <230642.patch.44591b6e8ac0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230642#discussion_r1188586614
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15739,7 +15739,10 @@ with pkgs;
>    mitama-cpp-result = callPackage ../development/libraries/mitama-cpp-result { };
>  
>    mitscheme = callPackage ../development/compilers/mit-scheme
> -    { texLive = texlive.combine { inherit (texlive) scheme-small epsf texinfo; }; };
> +    {
> +      texLive = texlive.combine { inherit (texlive) scheme-small epsf texinfo; };
> +      texinfo = texinfo6;
> +    };

```suggestion
    texLive = texlive.combine { inherit (texlive) scheme-small epsf texinfo; };
    texinfo = texinfo6;
  };
```
