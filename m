From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/minidlna: convert to structural settings
Date: Fri, 24 Dec 2021 04:24:55 +0000
Message-ID: <131261.rc774866628@nixpkgs.nixlore.dev>
In-Reply-To: <131261.rc676145200@nixpkgs.nixlore.dev>
References: <131261@nixpkgs.nixlore.dev> <131261.rc676145200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131261#discussion_r774866628
X-GitHub-Login: aanderse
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

You're looking for [`lib.formats.keyValue`](https://github.com/NixOS/nixpkgs/pull/150771). Let's get that merged and then you'll have exactly what you need.

Also, can you please look into `mkRenamedOptionModule` for the options you have removed?

This looks **great**, btw. Thanks!
