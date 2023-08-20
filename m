From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ragnarwm: init at 1.3.1
Date: Sun, 20 Aug 2023 09:59:34 +0000
Message-ID: <247909.rc1299347994@nixpkgs.nixlore.dev>
In-Reply-To: <247909.patch.0482394fe0eb@nixpkgs.nixlore.dev>
References: <247909@nixpkgs.nixlore.dev> <247909.patch.0482394fe0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247909#discussion_r1299347994
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ragnarwm.nix b/nixos/tests/ragnarwm.nix
> @@ -0,0 +1,32 @@
> [...]
> +  testScript = ''
> +    with subtest("ensure x starts"):
> +        machine.wait_for_x()
> +        machine.wait_for_file("/home/alice/.Xauthority")
> +        machine.succeed("xauth merge ~alice/.Xauthority")
> +
> +    with subtest("ensure we can open a new terminal"):
> +        # Sleeping a bit before the test, has it may help for sending keys

Nit: typo
```suggestion
        # Sleeping a bit before the test, as it may help for sending keys
```
