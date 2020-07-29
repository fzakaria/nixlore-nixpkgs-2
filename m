From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: some documentation improvements
Date: Wed, 29 Jul 2020 21:29:24 +0000
Message-ID: <93942.rc462600652@nixpkgs.nixlore.dev>
In-Reply-To: <93942.rc462597752@nixpkgs.nixlore.dev>
References: <93942@nixpkgs.nixlore.dev> <93942.rc462597752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93942#discussion_r462600652
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -3,8 +3,8 @@ pkgs: with pkgs.lib;
>  rec {
>  
>    # Check whenever fileSystem is needed for boot
> -  fsNeededForBoot = fs: fs.neededForBoot
> -                     || elem fs.mountPoint [ "/" "/nix" "/nix/store" "/var" "/var/log" "/var/lib" "/etc" ];
> +  baseNeededForBootList = [ "/" "/nix" "/nix/store" "/var" "/var/log" "/var/lib" "/etc" ];

~This is what `elem fs.mountPoint baseNeededForBootList` does as far as I know.~
This list contains actually each parent as well.
