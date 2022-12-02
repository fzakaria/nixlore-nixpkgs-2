From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Support external bootloader backends (RFC-0125)
Date: Fri, 02 Dec 2022 19:55:19 +0000
Message-ID: <172237.rc1038480483@nixpkgs.nixlore.dev>
In-Reply-To: <172237.rc882123493@nixpkgs.nixlore.dev>
References: <172237@nixpkgs.nixlore.dev> <172237.rc882123493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172237#discussion_r1038480483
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

https://github.com/NixOS/nixpkgs/pull/172237/files#diff-097959078eaf4721c05782835844d922b4810ac16f8aec1598881036648ba36aR43

with the comment you dropped in the last commit, I think, would be a good place!
