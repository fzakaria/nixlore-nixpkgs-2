From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd-sysupdate: init
Date: Tue, 18 Jul 2023 15:49:29 +0000
Message-ID: <243995.rc1266978960@nixpkgs.nixlore.dev>
In-Reply-To: <243995.rc1266591736@nixpkgs.nixlore.dev>
References: <243995@nixpkgs.nixlore.dev> <243995.rc1266591736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243995#discussion_r1266978960
X-GitHub-Login: nikstur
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

The more I think about it the stronger my preference for this structural setting style gets. Any user that wants to use this module has to look at the upstream docs anyways to figure out what options to set. So there is little value in adding more type safety on the Nix side to it but a lot of maintenance burden. This is a drawback that RFC-42 explicitly tries to address.
