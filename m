From: "zaldnoay" <zaldnoay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/frp: init frp module with a test
Date: Tue, 12 Sep 2023 14:55:17 +0000
Message-ID: <253995.rc1323172691@nixpkgs.nixlore.dev>
In-Reply-To: <253995.rc1323070564@nixpkgs.nixlore.dev>
References: <253995@nixpkgs.nixlore.dev> <253995.rc1323070564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253995#discussion_r1323172691
X-GitHub-Login: zaldnoay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frp.nix b/nixos/modules/services/networking/frp.nix
> @@ -0,0 +1,99 @@
> [...]
> +    let
> +      serviceWants = lib.optionals isClient [ "network-online.target" ];
> +      serviceAfter = if isClient then [ "network-online.target" ] else [ "network.target" ];
> +      serviceRestrictAddressFamilies = [ "AF_INET" "AF_INET6" ] ++ lib.optionals isClient [ "AF_UNIX" ];
> +      serviceCapability = lib.optionals isServer [ "CAP_NET_BIND_SERVICE" ];
> +      serviceStateDirectoryMode = lib.optionalString isServer "0700";
> +      serviceUMask = lib.optionalString isServer "0007";
> +      executableFile = if isClient then "frpc" else "frps";

These binds have been move to service unit. But I would like to keep `executableFile` here to to make the `ExecStart` more clearer. What do you think?
