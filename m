From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd-coredump: improve disabled state
Date: Wed, 27 Jul 2022 06:59:22 +0000
Message-ID: <182577.rc930688889@nixpkgs.nixlore.dev>
In-Reply-To: <182577@nixpkgs.nixlore.dev>
References: <182577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182577#discussion_r930688889
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-coredump-disabled.nix b/nixos/tests/systemd-coredump-disabled.nix
> @@ -0,0 +1,19 @@
> [...]
> +    systemd.coredump.enable = false;
> +    systemd.package = pkgs.systemd.override {
> +      withCoredump = false;
> +    };
> +  };
> +
> +  testScript = ''
> +    machine.wait_for_unit("multi-user.target")

In the systemd-coredump disabled test, I think we should also let the binary crash here and check for the default behaviour without the systemd sysctl snippet (core dump created in working directory).

You might want to add this logic into systemd-coredump, and override the config with the `specialisation` test feature.
