From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add btcpayserver
Date: Sun, 16 Aug 2020 16:30:34 +0000
Message-ID: <95104.rc471132008@nixpkgs.nixlore.dev>
In-Reply-To: <95104.rc469796092@nixpkgs.nixlore.dev>
References: <95104@nixpkgs.nixlore.dev> <95104.rc469796092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95104#discussion_r471132008
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/btcpayserver/default.nix b/pkgs/applications/blockchains/btcpayserver/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +    dotnet restore --source nixos BTCPayServer/BTCPayServer.csproj
> +    dotnet build --no-restore -c Release BTCPayServer/BTCPayServer.csproj
> +  '';
> +
> +  installPhase = ''
> +      mkdir -p $out/bin/
> +      echo -e '#!/usr/bin/env bash \n#launch BTCpayserver \nscriptdir=`dirname $(readlink $(which btcpayserver))` \ndotnet run --no-launch-profile --no-build -c Release -p "$scriptdir/../BTCPayServer/BTCPayServer.csproj" -- $@

Still getting the same error:
```
$ ./result/bin/btcpayserver
./result/bin/btcpayserver: line 3: dotnet: command not found
```
