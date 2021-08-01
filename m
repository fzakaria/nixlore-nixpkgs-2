From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Sun, 01 Aug 2021 18:50:12 +0000
Message-ID: <118093.rc680550585@nixpkgs.nixlore.dev>
In-Reply-To: <118093.rc672358735@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev> <118093.rc672358735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#discussion_r680550585
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -457,6 +486,19 @@ in {
>                  return trim(file_get_contents($file));
>                }
>              ''}
> +            ${optionalString (cfg.secretFile != null) ''
> +              function nix_read_secrets() {

done (with an additional parameter $error to model error messages in case the file could not be read)
