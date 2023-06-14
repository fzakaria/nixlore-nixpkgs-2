From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTest: adds support for lib.extend
Date: Wed, 14 Jun 2023 10:36:06 +0000
Message-ID: <235874.rc1229388818@nixpkgs.nixlore.dev>
In-Reply-To: <235874.patch.933851135002@nixpkgs.nixlore.dev>
References: <235874@nixpkgs.nixlore.dev> <235874.patch.933851135002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235874#discussion_r1229388818
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/lib-extend.nix b/nixos/tests/nixos-test-driver/lib-extend.nix
> @@ -0,0 +1,27 @@
> [...]
> +    overlays = [
> +      (new: old: {
> +        lib = old.lib.extend (self: super: {
> +          sorry_dave = "sorry dave";
> +        });
> +      })
> +    ];
> +  };

This relies on `builtins.currentSystem` instead of `stdenv.*Platform`, so it breaks `--argstr system foo-linux -A tests.nixos-test-driver.lib-extend`.
You could perhaps use the `pkgs.extend` function to add the overlay. That seems like a simpler solution than getting the parameters and mangling them back into a `localSystem`/`crossSystem` pair. (Or we could make Nixpkgs take *Platform parameters like NixOS does nowadays...)
