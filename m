From: "therishidesai" <therishidesai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: add tryEmptyPassphrase option
Date: Fri, 03 Feb 2023 23:27:56 +0000
Message-ID: <176828.rc1096378762@nixpkgs.nixlore.dev>
In-Reply-To: <176828.rc1096297716@nixpkgs.nixlore.dev>
References: <176828@nixpkgs.nixlore.dev> <176828.rc1096297716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176828#discussion_r1096378762
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -889,6 +942,10 @@ in
>            message = "boot.initrd.luks.devices.<name>.bypassWorkqueues is not supported for kernels older than 5.9";
>          }
> 
> +        { assertion = all (dev: dev.tryEmptyPassphrase && dev.keyFileTimeout != null ) (attrValues luks.devices);
> +          message = "boot.initrd.luks.devices.<name>.tryEmptyPassphrase requires a keyFileTimeout to be set";
> +        }
> +

Yeah I'm not sure why I had this in the first place. I don't think this is necessary.
