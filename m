From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-utils: pass native rpcsvc-proto to configureFlag
Date: Sun, 13 Dec 2020 06:58:22 +0000
Message-ID: <106763.rc541862102@nixpkgs.nixlore.dev>
In-Reply-To: <106763.rc541711517@nixpkgs.nixlore.dev>
References: <106763@nixpkgs.nixlore.dev> <106763.rc541711517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106763#discussion_r541862102
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nfs-utils/default.nix b/pkgs/os-specific/linux/nfs-utils/default.nix
> @@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
>        "--with-systemd=${placeholder "out"}/etc/systemd/system"
>        "--enable-libmount-mount"
>        "--with-pluginpath=${placeholder "lib"}/lib/libnfsidmap" # this installs libnfsidmap
> -      "--with-rpcgen=${rpcsvc-proto}/bin/rpcgen"
> +      "--with-rpcgen=${rpcsvc-proto.nativeDrv or rpcsvc-proto}/bin/rpcgen"

Ooh, didn't know you can do that. Thank you!
