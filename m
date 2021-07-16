From: "nixbitcoin" <nixbitcoin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btcpayserver: optional altcoin support
Date: Fri, 16 Jul 2021 09:47:45 +0000
Message-ID: <130162.rc671116078@nixpkgs.nixlore.dev>
In-Reply-To: <130162.rc670763710@nixpkgs.nixlore.dev>
References: <130162@nixpkgs.nixlore.dev> <130162.rc670763710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130162#discussion_r671116078
X-GitHub-Login: nixbitcoin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/btcpayserver/default.nix b/pkgs/applications/blockchains/btcpayserver/default.nix
> @@ -34,8 +36,9 @@ stdenv.mkDerivation rec {
>      nuget sources Add -Name tmpsrc -Source $TMP/nuget
>      nuget init ${linkFarmFromDrvs "deps" deps} $TMP/nuget
>  
> -    dotnet restore --source $TMP/nuget BTCPayServer/BTCPayServer.csproj
> -    dotnet publish --no-restore --output $out/share/$pname -c Release BTCPayServer/BTCPayServer.csproj
> +    # RazorCompileOnBuild needed for altcoin support
> +    dotnet restore --source $TMP/nuget ${optionalString altcoinSupport ''/p:Configuration="Altcoins-Release" /p:RazorCompileOnBuild=false''} BTCPayServer/BTCPayServer.csproj
> +    dotnet publish --no-restore --output $out/share/$pname ${optionalString altcoinSupport "-c Altcoins-Release"} BTCPayServer/BTCPayServer.csproj

Fixed in bf6cac3e7a94de1a5dc0da81899ec489780210a7
