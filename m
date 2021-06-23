From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bunnyfetch: fix build of bunnyfetch
Date: Wed, 23 Jun 2021 18:13:23 +0000
Message-ID: <127936.rc657351710@nixpkgs.nixlore.dev>
In-Reply-To: <127936.rc657332488@nixpkgs.nixlore.dev>
References: <127936@nixpkgs.nixlore.dev> <127936.rc657332488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127936#discussion_r657351710
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bunnyfetch/default.nix b/pkgs/tools/misc/bunnyfetch/default.nix
> @@ -1,28 +1,31 @@
> [...]
> -buildGoModule rec {
> -  pname = "bunnyfetch";
> -  version = "unstable-2021-05-24";
> +let buildGoModule116 = buildGoModule.override {
> +  go = buildPackages.go_1_16;
> +};
> +in
> +  buildGoModule rec {

How I built it is from my local copy of nixpkgs,
```
nixpkgs on  master took 12s ^ nix-build -A bunnyfetch
this path will be fetched (0.99 MiB download, 3.37 MiB unpacked):
  /nix/store/p1snkhk36f5as3psgiqh1agkmv3d20jr-bunnyfetch-unstable-2021-05-24
copying path '/nix/store/p1snkhk36f5as3psgiqh1agkmv3d20jr-bunnyfetch-unstable-2021-05-24' from 'https://cache.nixos.org'...
/nix/store/p1snkhk36f5as3psgiqh1agkmv3d20jr-bunnyfetch-unstable-2021-05-24

nixpkgs on  master took 37s ^ /nix/store/p1snkhk36f5as3psgiqh1agkmv3d20jr-bunnyfetch-unstable-2021-05-24/bin/bunnyfetch
            fortuneteller2k@superfluous
            OS NixOS
   (\ /)    Kernel 5.12.12-xanmod1-cacule
   ( . .)   Shell zsh
   c(")(")  WM wlroots wm
```
