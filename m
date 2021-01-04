From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] laminar: 0.8 -> 1.0
Date: Mon, 04 Jan 2021 10:52:30 +0000
Message-ID: <108334.rc551245193@nixpkgs.nixlore.dev>
In-Reply-To: <108334.patch.4e10c05d1f58@nixpkgs.nixlore.dev>
References: <108334@nixpkgs.nixlore.dev> <108334.patch.4e10c05d1f58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108334#discussion_r551245193
X-GitHub-Login: andir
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

I wonder if this is actually useful. Where does laminar look for configuration by default?

This feels like something that should be done in the NixOS modules instead.
