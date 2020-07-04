From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Sat, 04 Jul 2020 17:58:55 +0000
Message-ID: <92106.rc449792890@nixpkgs.nixlore.dev>
In-Reply-To: <92106.rc449707492@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev> <92106.rc449707492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#discussion_r449792890
X-GitHub-Login: Ma27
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

Well, right now `rpc-port` is promoted as replacement for `port`. So why not setting `rpc-port` to `port` using `mkDefault` if `port` is declared?

Usually, the `settings` can be used to override values. See https://github.com/Infinisil/rfcs/blob/config-option/rfcs/0042-config-option.md#an-example for that.
