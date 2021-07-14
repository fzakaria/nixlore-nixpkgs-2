From: "byrongibson" <byrongibson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia driver causing boot to hang with networking error
Date: Wed, 14 Jul 2021 18:18:38 +0000
Message-ID: <128591.c880109643@nixpkgs.nixlore.dev>
In-Reply-To: <128591@nixpkgs.nixlore.dev>
References: <128591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128591#issuecomment-880109643
X-GitHub-Login: byrongibson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:  adding the following line to configuration.nix made no difference:

`boot.extraModulePackages = [ config.boot.kernelPackages.nvidia_x11 ];`

The three lines in my configuration.nix relating to Nvidia are:

````
nixpkgs.config = { allowUnfree = true; };
boot.extraModulePackages = [ config.boot.kernelPackages.nvidia_x11 ];
services.xserver = { videoDrivers = [ "nvidia" ]; };
````
