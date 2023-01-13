From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Stash-bin: Init at 0.18.0
Date: Fri, 13 Jan 2023 12:06:15 +0000
Message-ID: <210307.rc1069342866@nixpkgs.nixlore.dev>
In-Reply-To: <210307.rc1069320176@nixpkgs.nixlore.dev>
References: <210307@nixpkgs.nixlore.dev> <210307.rc1069320176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210307#discussion_r1069342866
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/stash.nix b/nixos/modules/services/misc/stash.nix
> @@ -0,0 +1,133 @@
> [...]
> +    };
> +
> +    ffmpegPkg = mkOption {
> +      type = types.package;
> +      default = pkgs.ffmpeg;
> +      defaultText = literalExpression "pkgs.ffmpeg";
> +      description = "FFMpeg package to use.";
> +    };

I'd like to question the purpose of this option. What would the purpose of handing in a different ffmpeg package even be, when the default package should cover all use cases anyway

Please bring an argument or remove the option entirely.
