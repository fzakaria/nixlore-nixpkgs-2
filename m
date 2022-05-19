From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udisks2: add option mountOnMedia
Date: Thu, 19 May 2022 01:03:43 +0000
Message-ID: <153098.rc876496853@nixpkgs.nixlore.dev>
In-Reply-To: <153098.rc777202573@nixpkgs.nixlore.dev>
References: <153098@nixpkgs.nixlore.dev> <153098.rc777202573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153098#discussion_r876496853
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udisks2.nix b/nixos/modules/services/hardware/udisks2.nix
> @@ -21,23 +23,43 @@ with lib;
> [...]
>  
>      environment.systemPackages = [ pkgs.udisks2 ];
>  
>      services.dbus.packages = [ pkgs.udisks2 ];
>  
> -    systemd.tmpfiles.rules = [ "d /var/lib/udisks2 0755 root root -" ];
> +    systemd.tmpfiles.rules = [ "d /var/lib/udisks2 0755 root root -" ]
> +      ++ optional cfg.mountAtMedia "D! /media 0755 root root - ";

After going down a `fedora` rabbit hole I'm asking myself if `/media` is the right directory or not...

Maybe we should fixup the package to properly include [the upstream `tmpfiles.d` rules](https://github.com/storaged-project/udisks/blob/master/data/tmpfiles.d/udisks2.conf) and then just add `systemd.tmpfiles.packages = [ pkgs.udisks2 ];` - then at least we're not making queasy decisions ourselves... just letting upstream make those decisions :wink:
