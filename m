From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Mon, 21 Mar 2022 03:13:41 +0000
Message-ID: <164943.rc830728528@nixpkgs.nixlore.dev>
In-Reply-To: <164943.rc830720539@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.rc830720539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r830728528
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-initrd.nix b/nixos/tests/systemd-initrd.nix
> @@ -0,0 +1,11 @@
> [...]
> +  name = "systemd-initrd";
> +
> +  machine = { pkgs, ... }: {
> +    boot.initrd.systemd.enable = true;
> +  };
> +
> +  testScript = ''
> +    machine.wait_for_unit("basic.target")

`autoFormat` is implicitly tested because the machines in a nixos test use it to format their root disks. But an `autoResize` test would be good as well.
