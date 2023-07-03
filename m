From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Mon, 03 Jul 2023 15:43:18 +0000
Message-ID: <238777.c1618722912@nixpkgs.nixlore.dev>
In-Reply-To: <238777@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#issuecomment-1618722912
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > This should add `broken = isKernelOlderThan63` in the esdm package otherwise you will create a lot of spurious failed compilations for kernel modules.
> > 
> > 
> > Not sure if i understood correctly. I have changed it now (by adding the line `broken = versionOlder kernel.version "6.3";` in the meta field) in the default.nix of esdm_es (pkgs/os-specific/linux/esdm_es/default.
> 
> The wireguard package solves this with an assert but I don't know which is better:
> 
> https://github.com/NixOS/nixpkgs/blob/6c0da50f7f43508e4b17b03d77d9706c0d9bb0e0/pkgs/os-specific/linux/wireguard/default.nix#L4

Broken is better because it is skipped I think
