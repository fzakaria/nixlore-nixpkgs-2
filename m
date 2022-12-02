From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Support external bootloader backends (RFC-0125)
Date: Fri, 02 Dec 2022 14:03:48 +0000
Message-ID: <172237.rc1038174819@nixpkgs.nixlore.dev>
In-Reply-To: <172237.patch.38e50898148a@nixpkgs.nixlore.dev>
References: <172237@nixpkgs.nixlore.dev> <172237.patch.38e50898148a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172237#discussion_r1038174819
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -79,6 +79,11 @@ let
>  
>        echo -n "${toString config.system.extraDependencies}" > $out/extra-dependencies
>  
> +      ${optionalString (!config.boot.isContainer) ''

Ha, I forgot to defend this with `config.boot.bootspec.enable` too.
