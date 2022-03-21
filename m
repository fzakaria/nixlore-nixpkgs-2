From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Mon, 21 Mar 2022 02:39:05 +0000
Message-ID: <164943.rc830720539@nixpkgs.nixlore.dev>
In-Reply-To: <164943.r915087947@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.r915087947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r830720539
X-GitHub-Login: ckiee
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

Maybe also test `autoResize`/`autoFormat`?
