From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1-systemd: Add mdraid support (+ test)
Date: Wed, 13 Apr 2022 08:15:11 +0000
Message-ID: <168301.rc849205706@nixpkgs.nixlore.dev>
In-Reply-To: <168301.patch.dda7e9e3ee80@nixpkgs.nixlore.dev>
References: <168301@nixpkgs.nixlore.dev> <168301.patch.dda7e9e3ee80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168301#discussion_r849205706
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-initrd-mdraid.nix b/nixos/tests/systemd-initrd-mdraid.nix
> @@ -0,0 +1,45 @@
> [...]
> +    machine.succeed("bootctl set-default nixos-generation-1-specialisation-boot-mdraid.conf")
> +    machine.succeed("sync")
> +    machine.crash()
> +    machine.wait_for_unit("multi-user.target")
> +
> +    # Ensure we have successfully booted from the RAID
> +    assert "(initrd)" in machine.succeed("systemd-analyze")  # booted with systemd in stage 1
> +    assert "/dev/md127 on / type ext4" in machine.succeed("mount")

Why is this `/dev/md127`, but even though it was created as `/dev/md0`? Because `mdadm.conf` wasn't copied?
