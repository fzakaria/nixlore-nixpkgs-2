From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tailscale module doesn't load TUN kernel module
Date: Wed, 31 May 2023 11:15:42 +0000
Message-ID: <235098.c1569997096@nixpkgs.nixlore.dev>
In-Reply-To: <235098@nixpkgs.nixlore.dev>
References: <235098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235098#issuecomment-1569997096
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use tailscale and networkd, and it works fine for me. In my nixos configuration `config.boot.kernelModules` already contains `"tun"`, without me explicitly setting it.

I believe the reason for this is that [boot.enableContainers](https://search.nixos.org/options?channel=unstable&show=boot.enableContainers) is true by default, and that option [enables tun](https://github.com/NixOS/nixpkgs/blob/5e871d8aa6f57cc8e0dc087d1c5013f6e212b4ce/nixos/modules/virtualisation/nixos-containers.nix#L893-L898).

But yeah I agree that tailscale should enable the tun module explicitly.
