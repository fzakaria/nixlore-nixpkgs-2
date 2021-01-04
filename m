From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] laminar: 0.8 -> 1.0
Date: Mon, 04 Jan 2021 13:52:16 +0000
Message-ID: <108334.rc551328398@nixpkgs.nixlore.dev>
In-Reply-To: <108334.rc551245193@nixpkgs.nixlore.dev>
References: <108334@nixpkgs.nixlore.dev> <108334.rc551245193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108334#discussion_r551328398
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/laminar/default.nix b/pkgs/development/tools/continuous-integration/laminar/default.nix
> @@ -50,25 +44,18 @@ in stdenv.mkDerivation rec {
> [...]
> -  '' + (if enableSystemd then ''
>      sed -i "s,/etc/,$out/etc/," $out/lib/systemd/system/laminar.service
> -    sed -i "s,/usr/sbin/,$out/bin/," $out/lib/systemd/system/laminar.service
> -  '' else ''
> -    rm -r $out/lib # it contains only systemd unit file
> -  '');
> +  '' + lib.optionalString (customConfig != null) ''
> +    cp ${customConfig} $out/etc/laminar.conf

Well, laminar doesn‘t look into that file at all on its own.
That file contains environment variables supposed to be passed to laminar by systemd.
This option is useful when you want to use the vanilla systemd service that is part of this package.
Since I am planning on upstreaming a module for this, I don‘t think anyone would want to use it, though.
