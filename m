From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] add misskey package and module
Date: Mon, 21 Mar 2022 13:33:01 +0000
Message-ID: <161855.rc831110001@nixpkgs.nixlore.dev>
In-Reply-To: <161855.rc816427268@nixpkgs.nixlore.dev>
References: <161855@nixpkgs.nixlore.dev> <161855.rc816427268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161855#discussion_r831110001
X-GitHub-Login: yu-re-ka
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

Added `TimeOutSec = 60;` which matches the upstream service file
