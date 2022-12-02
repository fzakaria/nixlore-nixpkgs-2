From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Support external bootloader backends (RFC-0125)
Date: Fri, 02 Dec 2022 19:49:00 +0000
Message-ID: <172237.rc1038475622@nixpkgs.nixlore.dev>
In-Reply-To: <172237.rc882123493@nixpkgs.nixlore.dev>
References: <172237@nixpkgs.nixlore.dev> <172237.rc882123493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172237#discussion_r1038475622
X-GitHub-Login: RaitoBezarius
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

@cole-h We still need to address this with a comment, I think it can be moved somewhere safe.
