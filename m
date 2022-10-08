From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add documentation for the pkgs.portableService tool
Date: Sat, 08 Oct 2022 19:12:10 +0000
Message-ID: <193081.c1272381148@nixpkgs.nixlore.dev>
In-Reply-To: <193081@nixpkgs.nixlore.dev>
References: <193081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193081#issuecomment-1272381148
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A bit late, but something I'm missing in the documentation is how to enable portabled, since by default it's disable:
> 
> https://github.com/NixOS/nixpkgs/blob/889c3a8cbc91c0d10b34ab7825fa1f6d1d31668a/pkgs/os-specific/linux/systemd/default.nix#L95
> 
> I was confused by the fact that `portableclt` is mentioned, but it took me a bit to figure how to install it.
> 
> Anyways, thanks a lot @gdamjan for adding portable services to nixos

my general idea is to use `pkgs.portableService` as a way to deploy nix built services on non-nixos linuxen, and I didn't want bother the documentation with how to get portablectl on all the rest of Linux distros (Debian/Ubuntu need systemd-container installed, Arch, Fedora should have it by default etc).

nix built portable services don't make much sense on nix itself (except for testing maybe?) since you can just use nix natively to build your service.
