From: "nixbitcoin" <nixbitcoin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btcpayserver: optional altcoin support
Date: Thu, 15 Jul 2021 10:33:05 +0000
Message-ID: <130162.rc670341898@nixpkgs.nixlore.dev>
In-Reply-To: <130162.rc669640140@nixpkgs.nixlore.dev>
References: <130162@nixpkgs.nixlore.dev> <130162.rc669640140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130162#discussion_r670341898
X-GitHub-Login: nixbitcoin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/btcpayserver/default.nix b/pkgs/applications/blockchains/btcpayserver/default.nix
> @@ -34,8 +36,8 @@ stdenv.mkDerivation rec {
>      nuget sources Add -Name tmpsrc -Source $TMP/nuget
>      nuget init ${linkFarmFromDrvs "deps" deps} $TMP/nuget
>  
> -    dotnet restore --source $TMP/nuget BTCPayServer/BTCPayServer.csproj
> -    dotnet publish --no-restore --output $out/share/$pname -c Release BTCPayServer/BTCPayServer.csproj
> +    dotnet restore --source $TMP/nuget ${optionalString altcoinSupport ''/p:Configuration="Altcoins-Release" /p:RazorCompileOnBuild=false''} BTCPayServer/BTCPayServer.csproj

Actually not needed
