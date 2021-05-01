From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/radicale: add settings option
Date: Sat, 01 May 2021 12:42:36 +0000
Message-ID: <120440.rc624504931@nixpkgs.nixlore.dev>
In-Reply-To: <120440.rc624502985@nixpkgs.nixlore.dev>
References: <120440@nixpkgs.nixlore.dev> <120440.rc624502985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120440#discussion_r624504931
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/radicale.nix b/nixos/modules/services/networking/radicale.nix
> @@ -84,9 +161,43 @@ in
> [...]
>          Group = "radicale";
> +        StateDirectory = "radicale/collections";
> +        # Hardening
> +        CapabilityBoundingSet = "";
> +        DeviceAllow = [ "/dev/stdin" ];
> +        DevicePolicy = "strict";
> +        IPAddressAllow = mkIf bindLocalhost "localhost";
> +        IPAddressDeny = mkIf bindLocalhost "any";

It's not actually a hostname, it's a special name interpreted as `127.0.0.0/8 ::1/128` by systemd: https://www.freedesktop.org/software/systemd/man/systemd.resource-control.html#IPAddressAllow=ADDRESS%5B/PREFIXLENGTH%5D%E2%80%A6
