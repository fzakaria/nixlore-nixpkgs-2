From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nsis: enable builds on darwin.
Date: Tue, 27 Apr 2021 18:23:55 +0000
Message-ID: <120903.rc621485078@nixpkgs.nixlore.dev>
In-Reply-To: <120903.patch.97c3b52ec16b@nixpkgs.nixlore.dev>
References: <120903@nixpkgs.nixlore.dev> <120903.patch.97c3b52ec16b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120903#discussion_r621485078
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nsis/default.nix b/pkgs/development/tools/nsis/default.nix
> @@ -28,30 +29,34 @@ stdenv.mkDerivation rec {
>    '';
>  
>    nativeBuildInputs = [ sconsPackages.scons_3_1_2 ];
> -  buildInputs = [ zlib ];
> +  buildInputs = [ zlib libiconv ];
> +
> +  preBuild = (if stdenv.isLinux then ''

You could use `lib.optionalString` here like so:
```suggestion
  preBuild = lib.optionalString stdenv.isLinux ''
```
