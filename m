From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing-python.nix: Help users who need specialArgs
Date: Fri, 23 Dec 2022 17:46:11 +0000
Message-ID: <207441.rc1056522989@nixpkgs.nixlore.dev>
In-Reply-To: <207441.patch.d9283c04d539@nixpkgs.nixlore.dev>
References: <207441@nixpkgs.nixlore.dev> <207441.patch.d9283c04d539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207441#discussion_r1056522989
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -1,18 +1,26 @@
> [...]
>    # Modules to add to each VM
>  , extraConfigurations ? [ ]
>  }:
>  let
>    nixos-lib = import ./default.nix { inherit (pkgs) lib; };
>  in
>  
> +pkgs.lib.throwIf (args?specialArgs) ''

Defaults don't apply to @ pattern arguments. I've double checked that the tests work, and I've checked all the invocations that use the `testing-python.nix` path.
