From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd-coredump: improve disabled state
Date: Sun, 24 Jul 2022 06:18:03 +0000
Message-ID: <182577.rc928202348@nixpkgs.nixlore.dev>
In-Reply-To: <182577@nixpkgs.nixlore.dev>
References: <182577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182577#discussion_r928202348
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-coredump-disabled.nix b/nixos/tests/systemd-coredump-disabled.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  nodes.machine = { pkgs, lib, ... }: {
> +    systemd.coredump.enable = false;
> +    nixpkgs.config.packageOverrides = pkgs: {
> +      systemd = pkgs.systemd.override {
> +        withCoredump = false;
> +      };
> +    };

This makes the test cheaper:

```suggestion
    systemd.package = pkgs.systemd.override {
      withCoredump = false;
    };
```

systemd still triggers quite a few rebuilds.
