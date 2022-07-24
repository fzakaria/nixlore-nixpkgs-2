From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd-coredump: improve disabled state
Date: Sun, 24 Jul 2022 16:00:02 +0000
Message-ID: <182577.rc928278989@nixpkgs.nixlore.dev>
In-Reply-To: <182577@nixpkgs.nixlore.dev>
References: <182577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182577#discussion_r928278989
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-coredump-disabled.nix b/nixos/tests/systemd-coredump-disabled.nix
> @@ -0,0 +1,19 @@
> [...]
> +    maintainers = [ squalus ];
> +  };
> +
> +  nodes.machine = { pkgs, lib, ... }: {
> +    systemd.coredump.enable = false;
> +    systemd.package = pkgs.systemd.override {
> +      withCoredump = false;
> +    };

might it make sense to add `withCoredump` to systemd passthru and default `systemd.coredump.enable` to `systemd.package.withCoredump`?
