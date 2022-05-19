From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udisks2: add option mountOnMedia
Date: Thu, 19 May 2022 11:24:57 +0000
Message-ID: <153098.rc876937475@nixpkgs.nixlore.dev>
In-Reply-To: <153098.rc777202573@nixpkgs.nixlore.dev>
References: <153098@nixpkgs.nixlore.dev> <153098.rc777202573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153098#discussion_r876937475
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

I read some more documentation from upstream and I was mistaken in my assumption. Those `tmpfiles` rules assume mounting to `/run/media/$USER` which I'm guessing is not what you want...

What is your main motivation in this PR? If we better understand what your goal is maybe we can find the best solution easier.

My goal here is to keep us inline with upstream intentions and other distros.
