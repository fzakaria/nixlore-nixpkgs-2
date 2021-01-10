From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin: download error
Date: Sun, 10 Jan 2021 23:02:18 +0000
Message-ID: <108954.c757559612@nixpkgs.nixlore.dev>
In-Reply-To: <108954@nixpkgs.nixlore.dev>
References: <108954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108954#issuecomment-757559612
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lourkeur Huge thanks, that works. For reference in case anyone finds this:
> 
> I removed the nixos channel for `root` and for my user
> 
> ```
> nix-channel --remove nixos
> sudo nix-channel --remove nixos
> ```
> 
> Then added to the configuration of all my machines
> 
> ```nix
> nix.nixPath = [ "nixpkgs=${nixpkgs}" ];
> ```
> 
> By adding it to the imports as so:
> https://github.com/pinpox/nixos/blob/683caef1306df91420de53f2937fb01c8c2b688b/flake.nix#L22-L25
> 
> After rebuilding the configuration (or deploying) I had to logout and in again for $NIX_PATH to be set. It is now
> 
> for my user: `/home/pinpox/.nix-defexpr/channels:nixpkgs=/nix/store/02bj12ja21vibib3c1k065568x1d17ds-source`
> for root: `/root/.nix-defexpr/channels:nixpkgs=/nix/store/02bj12ja21vibib3c1k065568x1d17ds-source`
> 
> and I can run commands like `nix-shell -p pkgs.tor-browser-bundle-bin` without problems on both accounts. The only issue I still have, is that after rebuilding/rebooting the `nixos` channel seems to "reappear" in `nix-channel --list`. Does it get added automatically?

Good point, it does it on my machines too and comes from [here](https://github.com/NixOS/nixpkgs/blob/8d5eb691015063863e5f962268d62c24b73c6ca7/nixos/modules/services/misc/nix-daemon.nix#L582). Eh. Just ignore it, it'll get fixed eventually.

Have a nice day!
