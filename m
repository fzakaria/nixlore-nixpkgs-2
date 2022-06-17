From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omnisharp-roslyn: use buildDotnetModules
Date: Fri, 17 Jun 2022 10:21:27 +0000
Message-ID: <178004.rc899985707@nixpkgs.nixlore.dev>
In-Reply-To: <178004.patch.5b7f8d2e436d@nixpkgs.nixlore.dev>
References: <178004@nixpkgs.nixlore.dev> <178004.patch.5b7f8d2e436d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178004#discussion_r899985707
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -123,6 +123,8 @@ in stdenvNoCC.mkDerivation (args // {
>        trap "rm -rf $src $HOME" EXIT
>        pushd "$src"
>  
> +      rm -r global.json || true

I'm not really sure of this line. It's pretty hacky.

omnisharp-roslyn contains a postFixup hook which edits the global.json file - the default one upstream doesn't work with our dotnet version (it's pretty strict, I'm not sure why).

Since the `fetch-deps` passthru script uses the `src` attribute without patches, it doesnt work without removing the global.json file.

A better solution would be to use a patched source in this script, one that has all the patches and `preFixup`/`postFixup` hooks applied. I'm not sure how to do this hovewer.
