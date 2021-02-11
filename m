From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] laminar: 0.8 -> 1.0
Date: Thu, 11 Feb 2021 13:19:54 +0000
Message-ID: <108334.rc574493958@nixpkgs.nixlore.dev>
In-Reply-To: <108334.patch.4e10c05d1f58@nixpkgs.nixlore.dev>
References: <108334@nixpkgs.nixlore.dev> <108334.patch.4e10c05d1f58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108334#discussion_r574493958
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/laminar/default.nix b/pkgs/development/tools/continuous-integration/laminar/default.nix
> @@ -50,31 +43,23 @@ in stdenv.mkDerivation rec {
> [...]
> -  '' + (if enableSystemd then ''
> -    sed -i "s,/etc/,$out/etc/," $out/lib/systemd/system/laminar.service
> -    sed -i "s,/usr/sbin/,$out/bin/," $out/lib/systemd/system/laminar.service
> -  '' else ''
> -    rm -r $out/lib # it contains only systemd unit file
> -  '');
> +    rm -rf $out/lib # remove upstream systemd units
> +    rm -rf $out/etc # remove upstream config file

I am find with removing the files if they provide no value. Do we have proper manpages for the configuration or is the configuration file a good example?
