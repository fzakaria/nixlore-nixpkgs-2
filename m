From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Thu, 24 Mar 2022 15:17:13 +0000
Message-ID: <164943.rc834426431@nixpkgs.nixlore.dev>
In-Reply-To: <164943.rc833221929@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.rc833221929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r834426431
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -0,0 +1,379 @@
> [...]
> +      # we isolate for switch-root. Use a dummy package so that
> +      # generateUnits will generate drop-ins instead of unit files.
> +      packages = [(pkgs.runCommand "dummy" {} ''
> +        mkdir -p $out/etc/systemd/system
> +        touch $out/etc/systemd/system/systemd-{makefs,growfs}@.service
> +      '')];
> +      services."systemd-makefs@".unitConfig.IgnoreOnIsolate = true;
> +      services."systemd-growfs@".unitConfig.IgnoreOnIsolate = true;

@flokli If I force stage 1 into emergency mode and run `systemctl show sysroot.mount`, I see `Requires=dev-vda.device systemd-makefs@dev-vda.service system.slice`, meaning it does have a `Requires=` dependency on the makefs service. I remember digging through the fstab-generator code for quite a while before I figured out how it worked (the unit files themselves shown by `systemctl cat ...` don't make it clear either), but unfortunately I don't remember the cause I found for this `Requires=` dependency. Regardless, it is there, so `sysroot` gets unmounted without this `IgnoreOnIsolate` stuff.
