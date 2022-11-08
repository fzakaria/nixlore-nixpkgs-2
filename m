From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initrd-ssh: allow empty hostKeys
Date: Tue, 08 Nov 2022 20:06:05 +0000
Message-ID: <197382.rc1017066155@nixpkgs.nixlore.dev>
In-Reply-To: <197382.rc1009885493@nixpkgs.nixlore.dev>
References: <197382@nixpkgs.nixlore.dev> <197382.rc1009885493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197382#discussion_r1017066155
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
> @@ -134,20 +134,15 @@ in
>        ${cfg.extraConfig}
>      '';
>    in mkIf (config.boot.initrd.network.enable && cfg.enable) {
> +    warnings =
> +      if cfg.hostKeys == []

Personally I am undecided whether thats more readable, but changed it as recommended.
