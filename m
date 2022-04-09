From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib: add callLocklessFlake
Date: Sat, 09 Apr 2022 15:30:59 +0000
Message-ID: <167947.rc846648380@nixpkgs.nixlore.dev>
In-Reply-To: <167947.patch.cad8bbe58905@nixpkgs.nixlore.dev>
References: <167947@nixpkgs.nixlore.dev> <167947.patch.cad8bbe58905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167947#discussion_r846648380
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -13,6 +13,19 @@ rec {
> [...]
> +  /* imports a flake.nix without acknowledging its lock file, useful for
> +     referencing subflakes from a parent flake. The second argument allows
> +     specifying the inputs of this flake.
> +
> +     Example:
> +       callLocklessFlake ./directoryContainingFlake { inherit nixpkgs; }
> +  */
> +  callLocklessFlake = path: inputs: let

```suggestion
  callLocklessFlake = { path, inputs ? {} }: let
```

Make this extensible. For instance, might want to add a `sourceInfo` in the future; who knows what else.
