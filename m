From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd-coredump: improve disabled state
Date: Fri, 29 Jul 2022 06:45:54 +0000
Message-ID: <182577.rc932918922@nixpkgs.nixlore.dev>
In-Reply-To: <182577.rc930688889@nixpkgs.nixlore.dev>
References: <182577@nixpkgs.nixlore.dev> <182577.rc930688889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182577#discussion_r932918922
X-GitHub-Login: squalus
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

For the first point, that makes sense. I can add a test to check that the crashing program produces a coredump in the working directory, which is what we expect from the default sysctl config.

I don't understand the second point. Could you elaborate on this?
