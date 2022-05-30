From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrfs-progs: add udevSupport arg
Date: Mon, 30 May 2022 23:58:48 +0000
Message-ID: <174323.rc885115060@nixpkgs.nixlore.dev>
In-Reply-To: <174323.rc881002870@nixpkgs.nixlore.dev>
References: <174323@nixpkgs.nixlore.dev> <174323.rc881002870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174323#discussion_r885115060
X-GitHub-Login: SuperSandro2000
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

On is an alias to the other.
