From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Move `pam_fprintd.so` after `pam_unix.so`
Date: Thu, 22 Dec 2022 16:42:54 +0000
Message-ID: <171140.rc1055648795@nixpkgs.nixlore.dev>
In-Reply-To: <171140.patch.3284ed1f6f43@nixpkgs.nixlore.dev>
References: <171140@nixpkgs.nixlore.dev> <171140.patch.3284ed1f6f43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171140#discussion_r1055648795
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -542,6 +539,9 @@ let
>              )) +
>            optionalString cfg.unixAuth ''
>              auth sufficient pam_unix.so ${optionalString cfg.allowNullPassword "nullok"} ${optionalString cfg.nodelay "nodelay"} likeauth try_first_pass
> +          '' +
> +                    optionalString cfg.fprintAuth ''

formatting looks weird
