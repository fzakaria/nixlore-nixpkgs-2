From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 09 Jul 2023 22:33:05 +0000
Message-ID: <224881.rc1257555854@nixpkgs.nixlore.dev>
In-Reply-To: <224881.rc1257504114@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev> <224881.rc1257504114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1257555854
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
> @@ -0,0 +1,344 @@
> [...]
> +
> +
> +    stateDirectory = mkOption {
> +      type = types.path;
> +      default = "/etc/pihole";
> +      internal = true;
> +      description = ''Path for any pihole state files.
> +      pihole does not support any path other than /etc/pihole.'';

It's shared with the pihole-adminlte module, which needs read/write access to it: https://github.com/NixOS/nixpkgs/blob/f1a9471875272e24507b1b3475a45f59ff839175/nixos/modules/services/web-apps/pihole-adminlte.nix#L104
To avoid duplication I thought we may as well make it an internal option.
