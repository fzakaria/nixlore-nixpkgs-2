From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualization/amazon-init: enable option
Date: Sun, 14 Feb 2021 14:56:45 +0000
Message-ID: <112332.rc575820220@nixpkgs.nixlore.dev>
In-Reply-To: <112332.rc575757681@nixpkgs.nixlore.dev>
References: <112332@nixpkgs.nixlore.dev> <112332.rc575757681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112332#discussion_r575820220
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/amazon-init.nix b/nixos/modules/virtualisation/amazon-init.nix
> @@ -41,20 +45,45 @@ let
> [...]
> +      description = ''
> +        Enable or disable the amazon-init service.
> +      '';
> +    };
> +
> +    script = mkOption {
> +      default = script;
> +      type = types.str;

@SuperSandro2000: You're right, the actual type is `lines`.

To dive deeper, this option is used in `systemd.services.amazon-init.script`, which is an option defined in `nixos/modules/system/boot/systemd.nix` and is of type `lines`.

I changed this now and also added an example.

PTAL
