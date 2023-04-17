From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Mon, 17 Apr 2023 21:06:29 +0000
Message-ID: <169116.rc1169267226@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1168697135@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1168697135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1169267226
X-GitHub-Login: flokli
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

I think it's a conceptual question on how much of the network config in initrd should match the one on the real filesystem.

Personally, I'd be in favor of copying all of it in - it's small text files, most of the time the config won't differ much from the real OS, and the user can always put a lexicographically smaller unit file before to override it specifically for in-initrd.

That way, enabling networkd in initrd will give you the same config, which is the one of the least surprises.

At least for the .link files we /need/ to do it though, as doing it after udev started and the interfaces are already brought up will be too late.
