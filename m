From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Sat, 22 Jul 2023 20:59:07 +0000
Message-ID: <244907.rc1271342431@nixpkgs.nixlore.dev>
In-Reply-To: <244907.patch.9e39d7d98c74@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev> <244907.patch.9e39d7d98c74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1271342431
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/bootloaders.nix b/nixos/modules/system/boot/loader/bootloaders.nix
> @@ -0,0 +1,66 @@
> [...]
> +      example = literalExpression ''{ systemd-boot = finalSystemBootBuilder; }'';
> +      internal = true;
> +      description = lib.mdDoc ''
> +        An attribute set of builder for any potential bootloader.
> +        This is set internally by each bootloader with their
> +        final system boot builder script.
> +      '';
> +    };

More of a stylistic concern, can we move the submodule declaration into the `let` attribute. to make the actual option easier to parse visually?

Right now it took me a small while to realise that `boot.loader.builders` did not have options `id` and `script`, but was composed of submodules.
