From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Mon, 17 Apr 2023 20:43:41 +0000
Message-ID: <169116.rc1169248742@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1168697135@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1168697135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1169248742
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -16,16 +16,6 @@ let
> [...]
> -  # network daemons.
> -  # TODO move this into the initrd-network module when it exists
> -  initrdLinkUnits = pkgs.runCommand "initrd-link-units" {} ''
> -    mkdir -p $out
> -    ln -s ${udev}/lib/systemd/network/*.link $out/
> -    ${lib.concatMapStringsSep "\n" (file: "ln -s ${file} $out/") (lib.mapAttrsToList (n: v: "${v.unit}/${n}") (lib.filterAttrs (n: _: hasSuffix ".link" n) config.systemd.network.units))}
> -  '';
> -

@lilyinstarlight I *think* it's ok to just add this to `boot.initrd.systemd.network.units`, [like this](https://github.com/NixOS/nixpkgs/compare/0ff15452acae8164697dcb5bd7247d878ee59dad..3cb9534df64937f3425dbc0f63749cc83276791a). Does that seem good to you?
