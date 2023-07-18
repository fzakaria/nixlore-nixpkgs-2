From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd-sysupdate: init
Date: Tue, 18 Jul 2023 11:06:20 +0000
Message-ID: <243995.rc1266614306@nixpkgs.nixlore.dev>
In-Reply-To: <243995.rc1266591736@nixpkgs.nixlore.dev>
References: <243995@nixpkgs.nixlore.dev> <243995.rc1266591736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243995#discussion_r1266614306
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/sysupdate.nix b/nixos/modules/system/boot/systemd/sysupdate.nix
> @@ -0,0 +1,87 @@
> [...]
> +      description = lib.mdDoc ''
> +        Atomically update the host OS, container images, portable service
> +        images or other sources.
> +      '';
> +    };
> +
> +    transfers = lib.mkOption {
> +      type = with lib.types; attrsOf (attrsOf (attrsOf (oneOf [ str int bool ])));

The type right now is not that helpful on its own, it could be almost anything
