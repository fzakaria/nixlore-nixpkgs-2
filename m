From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/security/wrappers: make well-typed
Date: Sun, 12 Sep 2021 13:07:49 +0000
Message-ID: <126289.rc706835465@nixpkgs.nixlore.dev>
In-Reply-To: <126289.patch.fedd7cd69016@nixpkgs.nixlore.dev>
References: <126289@nixpkgs.nixlore.dev> <126289.patch.fedd7cd69016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126289#discussion_r706835465
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -5,23 +5,93 @@ let
> [...]
> +    options.owner = lib.mkOption
> +      { type = lib.types.str;
> +        default = "root";
> +        description = "The owner of the wrapper program.";
> +      };
> +    options.group = lib.mkOption
> +      { type = lib.types.str;
> +        default = "root";

I know I suggested that, but root is a good default for the group only for setuid, not for setgid, so maybe it's a better option to force the user to be always explicit and not have a default.
