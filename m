From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add btcpayserver
Date: Thu, 13 Aug 2020 09:32:36 +0000
Message-ID: <95104.rc469823378@nixpkgs.nixlore.dev>
In-Reply-To: <95104.rc469796092@nixpkgs.nixlore.dev>
References: <95104@nixpkgs.nixlore.dev> <95104.rc469796092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95104#discussion_r469823378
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

Also using `readlink` makes the scriptdir dependent on `$PATH`. I.e. if `btcpayserver` is not in `$PATH ` it won't start:
```
$ nix-build -A btcpayserver
...
$ ./result/bin/btcpayserver                                                                                                                                                                                                                                                                          
which: no btcpayserver in (/run/wrappers/bin:/home/mmilata/.nix-profile/bin:/etc/profiles/per-user/mmilata/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin)
readlink: missing operand
Try 'readlink --help' for more information.
dirname: missing operand
Try 'dirname --help' for more information.
./result/bin/btcpayserver: line 4: dotnet: command not found
```
Can you use the value of `$out` instead?
