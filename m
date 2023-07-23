From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Sun, 23 Jul 2023 01:45:00 +0000
Message-ID: <244907.rc1271368143@nixpkgs.nixlore.dev>
In-Reply-To: <244907.rc1271368022@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev> <244907.rc1271368022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1271368143
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -230,4 +230,16 @@ rec {
> [...]
> +  /* This will detect if a bootloader is enabled
> +   * without triggering deprecation notices     */
> +  enabledBootloader = name: value:
> +  let
> +    option = options.boot.loader.${name}.enable or null;
> +    acceptableBootloader = if option == null then false else option.definitions != [];
> +  in
> +  acceptableBootloader && value.enable;

Ah you just commented :D
