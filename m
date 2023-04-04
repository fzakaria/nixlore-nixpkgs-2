From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: adding advanced logs configuration
Date: Tue, 04 Apr 2023 13:53:10 +0000
Message-ID: <224654.rc1157292984@nixpkgs.nixlore.dev>
In-Reply-To: <224654.patch.c53c3948e3ce@nixpkgs.nixlore.dev>
References: <224654@nixpkgs.nixlore.dev> <224654.patch.c53c3948e3ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224654#discussion_r1157292984
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -351,6 +351,17 @@ let
>            ''}
>          '';
>  
> +        accessLogString = { file, format, buffer, gzip, flush, off ? [], ... }: "
> +          access_log "
> +            + optionalString (off == false && file != null) "${file} "

Better do a `if/else` based on the value of `off`, it makes the code more readable.
