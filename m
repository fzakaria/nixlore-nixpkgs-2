From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1-systemd: Add mdraid support (+ test)
Date: Wed, 13 Apr 2022 20:17:58 +0000
Message-ID: <168301.rc849863201@nixpkgs.nixlore.dev>
In-Reply-To: <168301.rc849205706@nixpkgs.nixlore.dev>
References: <168301@nixpkgs.nixlore.dev> <168301.rc849205706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168301#discussion_r849863201
X-GitHub-Login: lovesegfault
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

Might be nice to figure out how to get consistent naming to work, would make the test more strict.
