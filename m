From: "tghelew" <tghelew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LVM RAID1 device-mapper pointer error
Date: Mon, 30 Oct 2023 20:26:12 +0000
Message-ID: <250374.c1785981704@nixpkgs.nixlore.dev>
In-Reply-To: <250374@nixpkgs.nixlore.dev>
References: <250374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250374#issuecomment-1785981704
X-GitHub-Login: tghelew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MaelReitenbach 
You may want to add the following in your configuration.nix:
`
 boot.initrd.kernelModules = ["dm-raid"];
` 
and/or if needed (also/only) on the second stage of the boot process:
`
   boot.kernelModules = ["dm-raid"];
`
