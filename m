From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Thu, 30 Jun 2022 20:01:30 +0000
Message-ID: <118093.rc911402344@nixpkgs.nixlore.dev>
In-Reply-To: <118093.rc672358735@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev> <118093.rc672358735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#discussion_r911402344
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

note that there's now two functions: the nix_read_file function suggested here, and a nix_decode_json_file function which does the same but also handles json decoding & potential errors
