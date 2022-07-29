From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd-coredump: improve disabled state
Date: Fri, 29 Jul 2022 07:09:14 +0000
Message-ID: <182577.rc932933612@nixpkgs.nixlore.dev>
In-Reply-To: <182577.rc930688889@nixpkgs.nixlore.dev>
References: <182577@nixpkgs.nixlore.dev> <182577.rc930688889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182577#discussion_r932933612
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

If both tests run the binary, expect it to crash and then do some (slightly different) assertions, there's a lot of duplicate code. 

My proposal was to join the two files into a single `.nix` file, and use the `specialisation` test feature (grep `nixos/tests` for some other examples) to create two different VMs - one with coredump enabled, one with it being disabled (and `systemd.package` overridden to a version without support).

Then in the test script, boot both, assert `coredumpctl` showing the dump, and the other VM having produced the coredump in the working dir.
