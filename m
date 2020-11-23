From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update btcpayserver, nbxplorer
Date: Mon, 23 Nov 2020 11:36:52 +0000
Message-ID: <104313.rc528640320@nixpkgs.nixlore.dev>
In-Reply-To: <104313.rc528612385@nixpkgs.nixlore.dev>
References: <104313@nixpkgs.nixlore.dev> <104313.rc528612385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104313#discussion_r528640320
X-GitHub-Login: erikarvstedt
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

`DOTNET_CLI_TELEMETRY_OPTOUT` is already set [here](https://github.com/erikarvstedt/nixpkgs/blob/update-btcpayserver/pkgs/applications/blockchains/btcpayserver/default.nix#L31).
