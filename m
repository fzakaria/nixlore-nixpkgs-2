From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/esphome: init module
Date: Thu, 23 Mar 2023 13:16:26 +0000
Message-ID: <222617.rc1146183346@nixpkgs.nixlore.dev>
In-Reply-To: <222617.patch.8df62ec46c28@nixpkgs.nixlore.dev>
References: <222617@nixpkgs.nixlore.dev> <222617.patch.8df62ec46c28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222617#discussion_r1146183346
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

First Question: Can we only allow the `AF_INET` and `AF_INET6` when the tcp variant is being used and only `AF_UNIX` when the unix socket is enabled?
Second Question: Is the `AF_NETLINK` really needed, if so , for that is it being used ?
