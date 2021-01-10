From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] laminar: 0.8 -> 1.0
Date: Sun, 10 Jan 2021 18:58:17 +0000
Message-ID: <108334.rc554608325@nixpkgs.nixlore.dev>
In-Reply-To: <108334.rc551245193@nixpkgs.nixlore.dev>
References: <108334@nixpkgs.nixlore.dev> <108334.rc551245193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108334#discussion_r554608325
X-GitHub-Login: KAction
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

I am okay with removal of "customConfig" option. Config is not part of laminar itself (unlike, e.g how dwm does it).
