From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/radicale: add settings option
Date: Sat, 01 May 2021 12:36:06 +0000
Message-ID: <120440.rc624504206@nixpkgs.nixlore.dev>
In-Reply-To: <120440.rc624502985@nixpkgs.nixlore.dev>
References: <120440@nixpkgs.nixlore.dev> <120440.rc624502985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120440#discussion_r624504206
X-GitHub-Login: mweinelt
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

I wouldn't feel comfortable putting a hostname in there, but maybe that's just the networker in me speaking. But making it contingent on `bindLocalhost` sounds like a sensible approach.
