From: "stelcodes" <stelcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: support syncthing gui and api over unix sockets
Date: Tue, 03 Oct 2023 00:49:05 +0000
Message-ID: <247343.rc1343294492@nixpkgs.nixlore.dev>
In-Reply-To: <247343.rc1341641767@nixpkgs.nixlore.dev>
References: <247343@nixpkgs.nixlore.dev> <247343.rc1341641767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247343#discussion_r1343294492
X-GitHub-Login: stelcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -653,7 +671,7 @@ in {
>            ExecStart = ''
>              ${cfg.package}/bin/syncthing \
>                -no-browser \
> -              -gui-address=${cfg.guiAddress} \
> +              -gui-address=${if isUnixGui then "unix://" else ""}${cfg.guiAddress} \

I wasn't aware of that issue. I doubt submitting a git patch on the Syncthing forum will get reviewed. Seems like all development is done through [their GitHub repo](https://github.com/syncthing/syncthing/pulls).
