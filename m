From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd-coredump: improve disabled state
Date: Sun, 24 Jul 2022 16:07:20 +0000
Message-ID: <182577.rc928279891@nixpkgs.nixlore.dev>
In-Reply-To: <182577.patch.257db1dd4a2d@nixpkgs.nixlore.dev>
References: <182577@nixpkgs.nixlore.dev> <182577.patch.257db1dd4a2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182577#discussion_r928279891
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-coredump.nix b/nixos/tests/systemd-coredump.nix
> @@ -0,0 +1,16 @@
> [...]
> +  };
> +
> +  nodes.machine = { pkgs, lib, ... }: { };
> +
> +  testScript = ''
> +    machine.wait_for_unit("multi-user.target")
> +
> +    machine.wait_for_unit("systemd-coredump.socket")

Can we make this a bit more sophisticated? Try to run a small binary that coredumps, and ensure it's visible when invoking `coredumpctl`?
