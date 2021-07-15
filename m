From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btcpayserver: optional altcoin support
Date: Thu, 15 Jul 2021 19:54:19 +0000
Message-ID: <130162.rc670763710@nixpkgs.nixlore.dev>
In-Reply-To: <130162.patch.bf6cac3e7a94@nixpkgs.nixlore.dev>
References: <130162@nixpkgs.nixlore.dev> <130162.patch.bf6cac3e7a94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130162#discussion_r670763710
X-GitHub-Login: SuperSandro2000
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

```suggestion
    dotnet restore --source $TMP/nuget ${lib.optionalString altcoinSupport ''/p:Configuration="Altcoins-Release" /p:RazorCompileOnBuild=false''} BTCPayServer/BTCPayServer.csproj
    dotnet publish --no-restore --output $out/share/$pname ${lib.optionalString altcoinSupport "-c Altcoins-Release"} BTCPayServer/BTCPayServer.csproj
```
