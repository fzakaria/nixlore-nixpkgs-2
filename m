From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Wed, 12 Apr 2023 16:35:22 +0000
Message-ID: <169116.rc1164381144@nixpkgs.nixlore.dev>
In-Reply-To: <169116.patch.dd392d7c7694@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.patch.dd392d7c7694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1164381144
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/predictable-interface-names.nix b/nixos/tests/predictable-interface-names.nix
> @@ -8,25 +8,48 @@ let
> [...]
> +        services.check-interfaces = {
> +          requiredBy = ["initrd.target"];
> +          after = ["systemd-udev-settle.service"];
> +          serviceConfig.Type = "oneshot";
> +          path = [ pkgs.iproute2 ];
> +          inherit script;
> +        };
> +      };

Should setting these be conditional on `systemdStage1` instead of unconditionally set? (especially if we add asserts/warnings later on for the `boot.initrd.{pre,post}*Commands` options not supported with systemd stage-1...)
