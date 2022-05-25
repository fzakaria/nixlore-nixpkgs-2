From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Support external bootloader backends (RFC-0125)
Date: Wed, 25 May 2022 21:18:10 +0000
Message-ID: <172237.rc882123493@nixpkgs.nixlore.dev>
In-Reply-To: <172237.patch.5af481f67f29@nixpkgs.nixlore.dev>
References: <172237@nixpkgs.nixlore.dev> <172237.patch.5af481f67f29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172237#discussion_r882123493
X-GitHub-Login: SuperSandro2000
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

I wouldn't mind a comment here what is being sorted. On first look we substitute top-level and init and then select specializations from the json.
