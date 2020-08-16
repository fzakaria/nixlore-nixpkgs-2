From: "jonasnick" <jonasnick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add btcpayserver
Date: Sun, 16 Aug 2020 17:58:30 +0000
Message-ID: <95104.rc471140571@nixpkgs.nixlore.dev>
In-Reply-To: <95104.patch.2f55d6f69739@nixpkgs.nixlore.dev>
References: <95104@nixpkgs.nixlore.dev> <95104.patch.2f55d6f69739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95104#discussion_r471140571
X-GitHub-Login: jonasnick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/btcpayserver/default.nix b/pkgs/applications/blockchains/btcpayserver/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  installPhase = ''
> +      mkdir -p $out/bin/
> +      cp -r ./* $out
> +      script='#!/usr/bin/env bash\n#launch BTCpayserver\ndotnet run --no-launch-profile --no-build -c Release -p "REPLACE/BTCPayServer/BTCPayServer.csproj" -- $@'
> +      echo -e $script | sed "s@REPLACE@$out@g" > $out/bin/run.sh
> +      chmod +x $out/bin/run.sh
> +      ln -s $out/bin/run.sh $out/bin/btcpayserver

why do we need both `run.sh` and `btcpayserver`?
