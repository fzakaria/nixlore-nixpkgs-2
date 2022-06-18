From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omnisharp-roslyn: use buildDotnetModules
Date: Sat, 18 Jun 2022 07:44:36 +0000
Message-ID: <178004.rc900711631@nixpkgs.nixlore.dev>
In-Reply-To: <178004.rc899985707@nixpkgs.nixlore.dev>
References: <178004@nixpkgs.nixlore.dev> <178004.rc899985707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178004#discussion_r900711631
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

I used `srcOnly` instead, this seems like a more generic fix.
