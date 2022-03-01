From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] add misskey package and module
Date: Tue, 01 Mar 2022 03:45:40 +0000
Message-ID: <161855.rc816427268@nixpkgs.nixlore.dev>
In-Reply-To: <161855.patch.5a588563dd9c@nixpkgs.nixlore.dev>
References: <161855@nixpkgs.nixlore.dev> <161855.patch.5a588563dd9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161855#discussion_r816427268
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/misskey.nix b/nixos/modules/services/networking/misskey.nix
> @@ -0,0 +1,68 @@
> [...]
> +        ProtectKernelModules = true;
> +        ProtectKernelTunables = true;
> +        RestrictAddressFamilies = "AF_INET AF_INET6 AF_UNIX AF_NETLINK";
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = "@system-service";
> +        UMask = "0077";

It might be necessary to increase `TimeoutSec` here, or set it to `infinity`. 

In my testing, systemd was killing the pre-start script, because a migration was taking longer than the timeout. It was *actually* deadlocked, but I'm worried enough non-deadlocked migrations in a row may exceed the default timeout.
