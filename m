From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: fix multi-node test
Date: Sat, 29 Oct 2022 04:06:39 +0000
Message-ID: <198316.rc1008626453@nixpkgs.nixlore.dev>
In-Reply-To: <198316.patch.26a1bc4a49d8@nixpkgs.nixlore.dev>
References: <198316@nixpkgs.nixlore.dev> <198316.patch.26a1bc4a49d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198316#discussion_r1008626453
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s/multi-node.nix b/nixos/tests/k3s/multi-node.nix
> @@ -142,11 +142,9 @@ import ../make-test-python.nix ({ pkgs, lib, ... }:
> [...]
>  
>        for m in machines:
> -      '' # Fix-Me: Tests fail for 'aarch64-linux' as: "CONFIG_CGROUP_FREEZER: missing (fail)"
> -      + lib.optionalString (!pkgs.stdenv.isAarch64) ''m.succeed("k3s check-config")'' + ''
> -          m.succeed(
> -              "${pauseImage} | k3s ctr image import -"
> -          )
> +          ${ # Fix-Me: Tests fail for 'aarch64-linux' as: "CONFIG_CGROUP_FREEZER: missing (fail)"

I think this reads better if we add a python variable instead.

See https://github.com/euank/nixpkgs/commit/9d477c37ac1e05195d192a4b746f9c3764816930

I wrote up that commit before seeing that you already had a PR; please feel free to take those changes or modify what you've got here as you see fit!
