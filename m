From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Startx improvements
Date: Fri, 04 Dec 2020 21:56:33 +0000
Message-ID: <100774.rc536407060@nixpkgs.nixlore.dev>
In-Reply-To: <100774.patch.693a31ab7b53@nixpkgs.nixlore.dev>
References: <100774@nixpkgs.nixlore.dev> <100774.patch.693a31ab7b53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100774#discussion_r536407060
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -523,6 +523,16 @@ in
> [...]
>  
> +      logFile = mkOption {
> +        type = types.nullOr types.str;
> +        # Log at the default verbosity level to stderr rather than /var/log/X.*.log.
> +        default = "/dev/null";
> +        example = "/var/log/Xorg.0.log";
> +        description = ''
> +          Controls the file Xorg logs to.

Could you document the behavior on `null` as well?
