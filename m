From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Fri, 15 Jan 2021 22:00:12 +0000
Message-ID: <108562.rc558615290@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.481e1d3a77e1@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.481e1d3a77e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r558615290
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
> @@ -90,121 +92,147 @@ let
> [...]
>  
> -  enableParallelBuilding = true;
> +    enableParallelBuilding = true;
>  
> -  # See https://savannah.gnu.org/bugs/?50339
> -  F77_INTEGER_8_FLAG = if use64BitIdx then "-fdefault-integer-8" else "";
> +    # See https://savannah.gnu.org/bugs/?50339
> +    F77_INTEGER_8_FLAG = if use64BitIdx then "-fdefault-integer-8" else "";

```suggestion
    F77_INTEGER_8_FLAG = lib.optionalString use64BitIdx "-fdefault-integer-8";
```
