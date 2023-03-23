From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/esphome: init module
Date: Thu, 23 Mar 2023 13:30:43 +0000
Message-ID: <222617.rc1146202368@nixpkgs.nixlore.dev>
In-Reply-To: <222617.rc1146183346@nixpkgs.nixlore.dev>
References: <222617@nixpkgs.nixlore.dev> <222617.rc1146183346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222617#discussion_r1146202368
X-GitHub-Login: oddlama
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

I already tried restricting this further, but removing any of these results in the application not working. Removing `AF_NETLINK` results in `OSError: [Errno 97] Address family not supported by protocol`. My only guess is that this is related to using `python-zeroconf`.
