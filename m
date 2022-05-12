From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installation-cd: add more guest tools to NixOS graphical installation base
Date: Thu, 12 May 2022 09:45:58 +0000
Message-ID: <172668.c1124777213@nixpkgs.nixlore.dev>
In-Reply-To: <172668@nixpkgs.nixlore.dev>
References: <172668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172668#issuecomment-1124777213
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built the [installation-cd-graphical-calamares-gnome](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-gnome.nix) image with the following contents:
```nix
{ config, pkgs, ... }:
{
  imports = [
    <nixpkgs/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-gnome.nix>
    <nixpkgs/nixos/modules/installer/cd-dvd/channel.nix>
  ];
}
```
I measured the closure and dependencies size with: `nix path-info -sS ./result`
I measured the ISO output size with: `du --bytes ./result/iso/nixos-22.05pre-git-x86_64-linux.iso`

<table>
<tr>
	<th>
	<th> Closure size
	<th> Dependencies
	<th> ISO output size
<tr>
	<th> Before change
	<td> 2325202088 (2.3 GB)
	<td> 9315972760 (9.3 GB)
	<td> 2325200896 (2.3 GB)
<tr>
	<th> After change
	<td> 2332755112 (2.3 GB)
	<td> 9338300728 (9.3 GB)
	<td> 2332753920 (2.3 GB)
</table>

With this change, the size of the closure and the ISO increases by 7.553 MB.

I've introduced the change only in the graphical installer, where I expect the added convenience and beginner friendliness outweighs the size cost.
