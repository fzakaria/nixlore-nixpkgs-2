From: "kcalvinalvin" <kcalvinalvin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add btcpayserver
Date: Sun, 16 Aug 2020 18:24:10 +0000
Message-ID: <95104.rc471143162@nixpkgs.nixlore.dev>
In-Reply-To: <95104.rc469796092@nixpkgs.nixlore.dev>
References: <95104@nixpkgs.nixlore.dev> <95104.rc469796092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95104#discussion_r471143162
X-GitHub-Login: kcalvinalvin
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

:/ my bad, the script was calling the dotnet binary in my environment. Fix is pushed now (with writeScript as well)
