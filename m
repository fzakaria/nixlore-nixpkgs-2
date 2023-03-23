From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/esphome: init module
Date: Thu, 23 Mar 2023 13:25:07 +0000
Message-ID: <222617.rc1146194719@nixpkgs.nixlore.dev>
In-Reply-To: <222617.rc1146183346@nixpkgs.nixlore.dev>
References: <222617@nixpkgs.nixlore.dev> <222617.rc1146183346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222617#discussion_r1146194719
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/esphome.nix b/nixos/modules/services/home-automation/esphome.nix
> @@ -0,0 +1,153 @@
> [...]
> +        ProcSubset = "pid";
> +        ProtectSystem = "strict";
> +        RemoveIPC = true;
> +        RestrictAddressFamilies = [
> +          "AF_INET"
> +          "AF_INET6"
> +          "AF_NETLINK"
> +          "AF_UNIX"

Also one more note for the `AF_INET6`, maybe we want to tie it to the enablement of `networking.enableIPv6` https://search.nixos.org/options?channel=unstable&show=networking.enableIPv6&from=0&size=50&sort=relevance&type=packages&query=networking.enableIPv6 but that may happen automatically already, I dont know.
