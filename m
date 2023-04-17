From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Mon, 17 Apr 2023 21:16:13 +0000
Message-ID: <169116.rc1169274172@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1168697135@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1168697135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1169274172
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

> Personally, I'd be in favor of copying all of it in

We definitely can't do that, particularly because of things like wireguard that need secret files and whatnot. We could copy in everything that doesn't need support files from the host FS, but I don't know if we have a way to categorically know which those are. Plus there are kernel modules to consider; it's not always clear which kernel modules would need to be added to initrd to support the entirety of someone's networkd config.

That said, you can (and I do) just do `boot.initrd.systemd.network = config.systemd.network` to make them the same.

Anyway, as for the link units, the PR that added this comment also [linked to an issue](https://github.com/systemd/systemd/issues/7293), but that issue was closed by [this](https://github.com/systemd/systemd/pull/11881) way *before* that PR was even made. I'm wondering why that systemd change isn't enough to resolve the problem. *Surely* you're not expected to do your interface renaming in stage 1. In fact, the comments in the issue suggest that the udev rules to rename the interface in stage 2 should happen before `networkd` is even notified the interface is ready.

But again, that's probably a concern for a future PR.
