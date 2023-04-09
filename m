From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: adding advanced logs configuration
Date: Sun, 09 Apr 2023 17:06:16 +0000
Message-ID: <224654.rc1161314750@nixpkgs.nixlore.dev>
In-Reply-To: <224654.rc1161311782@nixpkgs.nixlore.dev>
References: <224654@nixpkgs.nixlore.dev> <224654.rc1161311782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224654#discussion_r1161314750
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -111,6 +111,30 @@ let
> [...]
> +      access_log off;"
> +    else "
> +      access_log "
> +        + optionalString (file != null) "${file} "
> +        + optionalString (buffer != null || gzip != null || (buffer != null && flush != null)) "${format} "
> +        + optionalString (buffer != null) "buffer=${buffer} "
> +        + optionalString (gzip == 1) "gzip "
> +        + optionalString (gzip != 1 && gzip != null) "gzip=${toString gzip} "

This way of recording is shown in the examples in the nginx documentation. I can return `gzip=1` variant.
