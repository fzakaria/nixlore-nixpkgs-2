From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Wed, 12 Apr 2023 17:26:49 +0000
Message-ID: <169116.rc1164435201@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1164381144@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1164381144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1164435201
X-GitHub-Login: ElvishJerricco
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

That's a fair point. It doesn't have any material effect, but might as well be written that way.
