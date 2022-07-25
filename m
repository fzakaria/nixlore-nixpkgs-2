From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd-coredump: improve disabled state
Date: Mon, 25 Jul 2022 17:20:16 +0000
Message-ID: <182577.rc929123099@nixpkgs.nixlore.dev>
In-Reply-To: <182577.rc928279891@nixpkgs.nixlore.dev>
References: <182577@nixpkgs.nixlore.dev> <182577.rc928279891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182577#discussion_r929123099
X-GitHub-Login: squalus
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

Improved the test to verify that a crashing service actually shows up in coredumpctl.
