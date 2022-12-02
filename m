From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Support external bootloader backends (RFC-0125)
Date: Fri, 02 Dec 2022 20:21:11 +0000
Message-ID: <172237.rc1038503559@nixpkgs.nixlore.dev>
In-Reply-To: <172237.rc882123493@nixpkgs.nixlore.dev>
References: <172237@nixpkgs.nixlore.dev> <172237.rc882123493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172237#discussion_r1038503559
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/bootspec.nix b/nixos/modules/system/activation/bootspec.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +          ${pkgs.jq}/bin/jq '
> +            .toplevel = $toplevel |
> +            .init = $init
> +            ' \
> +            --sort-keys \
> +            --arg toplevel "$out" \
> +            --arg init "$out/init" \

I have a better idea, coming soon (if it works). (What I don't  like about just moving it up there is that it's far from where the specialisation stuff is happening, so it's difficult to immediately know what it's talking about.)
