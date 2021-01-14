From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Shrink the ZFS closure by making mail support optional
Date: Thu, 14 Jan 2021 20:53:20 +0000
Message-ID: <109345.rc557692149@nixpkgs.nixlore.dev>
In-Reply-To: <109345.rc557195571@nixpkgs.nixlore.dev>
References: <109345@nixpkgs.nixlore.dev> <109345.rc557195571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109345#discussion_r557692149
X-GitHub-Login: cole-h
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

The only `inetutils` binary it (maybe) uses is in `update-smart-drivedb` (`ftp`), which has a comment nearby  of `# OpenBSD`. Say the word and I'll make them both optional; I don't know if that single use of `ftp` is worth "breaking" or not (considering it also supports `curl`, `wget`, `svn`, etc).
