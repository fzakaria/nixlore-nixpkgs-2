From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/minidlna: convert to structural settings
Date: Sun, 25 Jul 2021 13:16:18 +0000
Message-ID: <131261.rc676145200@nixpkgs.nixlore.dev>
In-Reply-To: <131261.patch.7113eb557455@nixpkgs.nixlore.dev>
References: <131261@nixpkgs.nixlore.dev> <131261.patch.7113eb557455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131261#discussion_r676145200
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

Please add a `settings` option instead. See https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md for motivation and details. If you need a hand please don't hesitate to say so
