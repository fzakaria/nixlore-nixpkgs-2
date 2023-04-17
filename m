From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Mon, 17 Apr 2023 18:07:53 +0000
Message-ID: <169116.rc1169107164@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1168697135@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1168697135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1169107164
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

@lilyinstarlight Good catch. I thought the `systemd.contents = mkUnitFiles "/etc/" cfg;` line was all we needed but that's clearly not quite the same thing since it isn't including all stage 2 link units.
