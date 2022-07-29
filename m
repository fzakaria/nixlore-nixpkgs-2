From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd-coredump: improve disabled state
Date: Fri, 29 Jul 2022 07:51:08 +0000
Message-ID: <182577.rc932965283@nixpkgs.nixlore.dev>
In-Reply-To: <182577.rc930688889@nixpkgs.nixlore.dev>
References: <182577@nixpkgs.nixlore.dev> <182577.rc930688889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182577#discussion_r932965283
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

Ok, that makes sense. I reworked it to use one test file and a specialisation for the disabled case. But I'm having trouble getting it to switch to a new configuration and then reboot. I think I need to run `nix-env` to set the system profile to the new specialisation, and then run `switch-to-configuration boot`, then restart the machine. Haven't been able to get this working yet.
