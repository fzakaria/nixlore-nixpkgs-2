From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update kbd, add tests
Date: Sun, 11 Apr 2021 02:39:26 +0000
Message-ID: <119096.rc611120371@nixpkgs.nixlore.dev>
In-Reply-To: <119096@nixpkgs.nixlore.dev>
References: <119096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119096#discussion_r611120371
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kbd.nix b/nixos/tests/kbd.nix
> @@ -0,0 +1,20 @@
> [...]
> +    machine.succeed("loadkeys us")
> +    machine.succeed("loadkeys fr")
> +    machine.succeed("loadkeys de")
> +    machine.succeed("loadkeys neo")
> +    machine.succeed("loadkeys bone")
> +    machine.succeed("loadkeys es-olpc")
> +    machine.succeed("loadkeys dvorak")
> +    machine.succeed("loadkeys colemak")

As mentioned in my comment to @ofborg, we already have a [`keymap` test](https://github.com/NixOS/nixpkgs/blob/4b21d06df01d181ad91f5ba224b9cd3819f4949a/nixos/tests/keymap.nix) which not only tests `loadkeys` but tests whether the mapping is correctly applied. At the moment only `azerty`, `colemak`, `dvorak`, `dvp`, `neo` and  `qwertz` is tested, so if you're using another layout, feel free to add a subtest there.
