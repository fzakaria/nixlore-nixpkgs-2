From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-language-server (Microsoft): enable on darwin
Date: Fri, 29 May 2020 06:07:47 +0000
Message-ID: <89150.rc432273725@nixpkgs.nixlore.dev>
In-Reply-To: <89150.patch.99d252b18277@nixpkgs.nixlore.dev>
References: <89150@nixpkgs.nixlore.dev> <89150.patch.99d252b18277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89150#discussion_r432273725
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/dotnet-modules/python-language-server/default.nix b/pkgs/development/dotnet-modules/python-language-server/default.nix
> @@ -69,23 +75,23 @@ stdenv.mkDerivation {
> [...]
> +    cp -r output/bin/Release/${platform}-x64/publish $out/lib
>  
>      mkdir $out/bin
>      makeWrapper $out/lib/Microsoft.Python.LanguageServer $out/bin/python-language-server
>    '';
>  
> -  postFixup = ''
> +  postFixup = stdenv.lib.optionalString (!stdenv.hostPlatform.isDarwin) ''

I am very unsure if this is ok. These are dylibs on darwin and are bundled with python-language-server (not in these locations)
