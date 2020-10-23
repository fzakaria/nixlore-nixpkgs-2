From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-build-vms: use `pkgs.qemu` for virtualisation
Date: Fri, 23 Oct 2020 20:45:55 +0000
Message-ID: <101473.c715581671@nixpkgs.nixlore.dev>
In-Reply-To: <101473@nixpkgs.nixlore.dev>
References: <101473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101473#issuecomment-715581671
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rnhmjoj with a command like this:
> 
> ```
> $ cat foo.nix
> { vm = {}; }
> $ nixos-build-vms -I nixpkgs=`pwd` foo.nix
> ```
> 
> @andir not sure if I'm missing something, but using `driverInteractive` doesn't open a QEMU window.

Oh yeah I see the issue now. I somehow did expect that the driver script was the only place that required the variable qemu parameter. I'll have to pass it down the module system eval as well. I'll get to work on fixing that right away.
