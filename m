From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrfs-progs: add udevSupport arg
Date: Wed, 25 May 2022 13:52:10 +0000
Message-ID: <174323.rc881681395@nixpkgs.nixlore.dev>
In-Reply-To: <174323.rc881002870@nixpkgs.nixlore.dev>
References: <174323@nixpkgs.nixlore.dev> <174323.rc881002870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174323#discussion_r881681395
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/btrfs-progs/default.nix b/pkgs/tools/filesystems/btrfs-progs/default.nix
> @@ -31,7 +33,11 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  configureFlags = lib.optional stdenv.hostPlatform.isMusl "--disable-backtrace --disable-libudev";
> +  configureFlags = let
> +      musl = stdenv.hostPlatform.isMusl;
> +    in
> +      (lib.optional musl "--disable-backtrace") ++
> +      (lib.optional (musl || disableUdev) "--disable-libudev");

I've changed the structure as suggested but just to confirm, this should stay as `stdenv.hostPlatform.isMusl`, right?
