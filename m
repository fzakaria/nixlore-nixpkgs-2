From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Thu, 30 Jun 2022 20:04:58 +0000
Message-ID: <118093.rc911404577@nixpkgs.nixlore.dev>
In-Reply-To: <118093.patch.3fbc2a433d76@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev> <118093.patch.3fbc2a433d76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#discussion_r911404577
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -684,13 +723,34 @@ in {
> [...]
> +
> +            $CONFIG = array_replace_recursive($CONFIG, $EXTRACONFIG);
> +            ${optionalString (cfg.secretFile != null) ''
> +              $CONFIG = array_replace_recursive($CONFIG, nix_decode_json_file(
> +                "${cfg.secretFile}",
> +                "Cannot start Nextcloud, secrets file %s set by NixOS doesn't exist!"
> +              ));
> +            ''}

Nit: Why are these different. Can we just do the one-line version for both extraconfig and secret?
