From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initrd-ssh: allow empty hostKeys
Date: Mon, 31 Oct 2022 21:24:14 +0000
Message-ID: <197382.rc1009885493@nixpkgs.nixlore.dev>
In-Reply-To: <197382.patch.3c1906b2023a@nixpkgs.nixlore.dev>
References: <197382@nixpkgs.nixlore.dev> <197382.patch.3c1906b2023a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197382#discussion_r1009885493
X-GitHub-Login: ck3d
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

you can simplify the if statement with:
lib.optional (cfg.hostKeys == []) "..."
