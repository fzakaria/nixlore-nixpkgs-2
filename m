From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: 3.4.0 -> 3.4.2, add missing dependencies, add a simple test
Date: Tue, 09 Nov 2021 15:39:00 +0000
Message-ID: <138800.rc745740335@nixpkgs.nixlore.dev>
In-Reply-To: <138800.rc745689834@nixpkgs.nixlore.dev>
References: <138800@nixpkgs.nixlore.dev> <138800.rc745689834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138800#discussion_r745740335
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sabnzbd.nix b/nixos/tests/sabnzbd.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  machine = { pkgs, ... }: {
> +    services.sabnzbd = {
> +      enable = true;
> +    };
> +
> +    # unrar is unfree
> +    nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [ "unrar" ];

`unzip` is being inserted as part of `makeWrapper` in the `sabnzbd` package itself.
