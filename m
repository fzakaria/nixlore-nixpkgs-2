From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.patat: unbreak
Date: Sat, 05 Nov 2022 21:30:13 +0000
Message-ID: <199758.rc1014729159@nixpkgs.nixlore.dev>
In-Reply-To: <199758.patch.acc7b1b56f39@nixpkgs.nixlore.dev>
References: <199758@nixpkgs.nixlore.dev> <199758.patch.acc7b1b56f39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199758#discussion_r1014729159
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -215489,7 +215489,6 @@ self: {
>         license = lib.licenses.gpl2Only;
>         hydraPlatforms = lib.platforms.none;

```suggestion
```

When marking a haskell-package unbroken, you have to make sure to remove this `hydraPlatforms` line as well, otherwise Hydra won't build the package.

This would happen automatically the next time we regenerated the package set, but I imagine you'd want this to happen immediately for this PR as well.
