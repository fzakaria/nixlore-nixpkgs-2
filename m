From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Sun, 19 Jul 2020 08:05:44 +0000
Message-ID: <92106.rc456876542@nixpkgs.nixlore.dev>
In-Reply-To: <92106.rc449707492@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev> <92106.rc449707492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#discussion_r456876542
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -66,21 +67,15 @@ in
> [...]
>          description = ''
>            The permissions to set for download-dir and incomplete-dir.
> -          They will be applied on every service start.
> +          If not null, they will be applied on every service start.
>          '';
>        };
>  
> -      port = mkOption {

@Ma27 maybe I misunderstood your discussion. I was trying to suggest a resolution to the issue of `port` vs `rpc-port`. But considering:

> The benefit of "non-settings" options is that you have documentation and explicit type-checking etc.

I'm not strongly opinionated.
