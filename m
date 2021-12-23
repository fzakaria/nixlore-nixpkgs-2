From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/minidlna: convert to structural settings
Date: Thu, 23 Dec 2021 20:55:13 +0000
Message-ID: <131261.rc774775357@nixpkgs.nixlore.dev>
In-Reply-To: <131261.rc676145200@nixpkgs.nixlore.dev>
References: <131261@nixpkgs.nixlore.dev> <131261.rc676145200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131261#discussion_r774775357
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/minidlna.nix b/nixos/modules/services/networking/minidlna.nix
> @@ -108,6 +108,31 @@ in
> [...]
> +          Instead of waiting on announces, one can open the port UDP 1900
> +          to use SSDP discovery. Furthermore setting announce interval
> +          to 90000 may be a solution if you are experiencing disconnects
> +          with certain clients.
> +        '';
> +    };
> +
> +    services.minidlna.inotify = mkOption {

I've converted entire module to structural settings. However this one utilizes a non-standard `ini` file. Is it possible to generate with `formats.ini`, but without yielding the header part?
