From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/security/wrappers: make well-typed
Date: Sun, 12 Sep 2021 13:06:31 +0000
Message-ID: <126289.rc706835286@nixpkgs.nixlore.dev>
In-Reply-To: <126289.patch.fedd7cd69016@nixpkgs.nixlore.dev>
References: <126289@nixpkgs.nixlore.dev> <126289.patch.fedd7cd69016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126289#discussion_r706835286
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -5,23 +5,93 @@ let
> [...]
> +    options.group = lib.mkOption
> +      { type = lib.types.str;
> +        default = "root";
> +        description = "The group of the wrapper program.";
> +      };
> +    options.permissions = lib.mkOption
> +      { type = fileModeType;
> +        default  = "u+rx,g+x,o+x";

default and example should probably use `=` instead of `+`, otherwise the actual mode depends on the umask of the activation script
