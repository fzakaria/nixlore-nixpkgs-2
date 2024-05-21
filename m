From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Tue, 21 May 2024 22:33:25 +0000
Message-ID: <143820.rc1609019971@nixpkgs.nixlore.dev>
In-Reply-To: <143820.rc1606939046@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev> <143820.rc1606939046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#discussion_r1609019971
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nixos-jobserver.nix b/nixos/modules/services/misc/nixos-jobserver.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +      script = ''
> +        nixos-jobserver \
> +          -t ${toString cfg.tokens} \
> +          -u ${escapeShellArg cfg.owner} \
> +          -g ${escapeShellArg cfg.group} \
> +          ${tokenFile}
> +      '';

Made it `exec`
