From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update btcpayserver, nbxplorer
Date: Mon, 23 Nov 2020 10:45:12 +0000
Message-ID: <104313.rc528612385@nixpkgs.nixlore.dev>
In-Reply-To: <104313.patch.ae1716cb7e73@nixpkgs.nixlore.dev>
References: <104313@nixpkgs.nixlore.dev> <104313.patch.ae1716cb7e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104313#discussion_r528612385
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/btcpayserver/default.nix b/pkgs/applications/blockchains/btcpayserver/default.nix
> @@ -37,21 +35,15 @@ stdenv.mkDerivation rec {
> [...]
> -    dotnet build -c Release BTCPayServer/BTCPayServer.csproj
> -  '';
> -
> -  runScript =  ''
> -    #!${bash}/bin/bash
> -    DOTNET_CLI_TELEMETRY_OPTOUT=1 exec ${dotnetSdk}/bin/dotnet run --no-launch-profile --no-build \
> -      -c Release -p @@SHARE@@/BTCPayServer/BTCPayServer.csproj -- "$@"
> +    dotnet publish --no-restore --output $out/share/$pname -c Release BTCPayServer/BTCPayServer.csproj

```suggestion
    DOTNET_CLI_TELEMETRY_OPTOUT=1 dotnet publish --no-restore --output $out/share/$pname -c Release BTCPayServer/BTCPayServer.csproj
```
