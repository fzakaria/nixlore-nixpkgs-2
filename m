From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Shrink the ZFS closure by making mail support optional
Date: Thu, 14 Jan 2021 08:32:50 +0000
Message-ID: <109345.rc557195571@nixpkgs.nixlore.dev>
In-Reply-To: <109345.patch.a206194b4ec0@nixpkgs.nixlore.dev>
References: <109345@nixpkgs.nixlore.dev> <109345.patch.a206194b4ec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109345#discussion_r557195571
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/smartmontools/default.nix b/pkgs/tools/system/smartmontools/default.nix
> @@ -26,7 +27,7 @@ in stdenv.mkDerivation rec {
>    postPatch = "cp -v ${driverdb} drivedb.h";
>  
>    configureFlags = [
> -    "--with-scriptpath=${stdenv.lib.makeBinPath [ mailutils inetutils ]}"
> +    "--with-scriptpath=${lib.makeBinPath ([ inetutils ] ++ lib.optional enableMail mailutils)}"

Does it even need `inetutils` when not enabling mail support?  I can't think of another reason why smartmontools should talk to the network.
