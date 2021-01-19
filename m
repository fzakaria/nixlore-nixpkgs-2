From: "pmeiyu" <pmeiyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: don't use iptables-nftables
Date: Tue, 19 Jan 2021 02:29:32 +0000
Message-ID: <109722.c762560921@nixpkgs.nixlore.dev>
In-Reply-To: <109722@nixpkgs.nixlore.dev>
References: <109722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109722#issuecomment-762560921
X-GitHub-Login: pmeiyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pmeiyu Thanks for digging into the problem more. Based on that, I think this pr (reverting back from iptables-nftables to iptables-legacy for now) seems right.
> If you can pull it in locally and verify it fixes the issue you ran into, that'd be helpful!
> 
> You should be able to test it locally on nixos with something like:
> 
> ```nix
> nixpkgs.overlays = [
>   (super: self: { libvirt = (import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/066676b839a217f6b1b5d8ab05842604d33b7258.tar.gz") {}).libvirt; })
> ];
> ```
> 
> in `configuration.nix`

I have tested this code snippet and can confirm libvirt's firewall is back to normal. Thank you. @euank
