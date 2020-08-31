From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-install: add support for flakes
Date: Mon, 31 Aug 2020 04:21:41 +0000
Message-ID: <95194.c683540794@nixpkgs.nixlore.dev>
In-Reply-To: <95194@nixpkgs.nixlore.dev>
References: <95194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95194#issuecomment-683540794
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hardware-configuration.nix imports <nixpkgs/nixos/modules/installer/scan/not-detected.nix>. I'm not sure how, but we should somehow take care of this when using flakes.

~~`By having a module which does whatever detected.nix / not-detected.nix do (which is not a lot currently) depending on a boolean value which `nixos-generate-config` should write in `hardware-configuration.nix` ?`~~

~~`**edit**: or by dropping detected.nix / not-detected.nix all together and just flipping `hardware.enableRedistributableFirmware` in `nixos-generate-config` ..`~~

Ok never mind, it uses `modulesPath` anyway these days. You probably meant the case where people already have a generated `hardware-configuration.nix`.. I guess they can just regenerate it then?
