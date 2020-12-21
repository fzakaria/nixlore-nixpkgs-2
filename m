From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] haskellPackages.gitit: jailbreak to unbreak gitit
Date: Mon, 21 Dec 2020 12:47:53 +0000
Message-ID: <107310.rc546687218@nixpkgs.nixlore.dev>
In-Reply-To: <107310.patch.aeef3e5eb7f7@nixpkgs.nixlore.dev>
References: <107310@nixpkgs.nixlore.dev> <107310.patch.aeef3e5eb7f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107310#discussion_r546687218
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -102752,7 +102752,7 @@ self: {
>         description = "Wiki using happstack, git or darcs, and pandoc";
>         license = "GPL";
>         hydraPlatforms = stdenv.lib.platforms.none;
> -       broken = true;
> +       jailbreak = true;

You'll need to remove the `hydraPlatforms` line, otherwise Hydra won't build and distribute this package.

(Sorry, I realize my explanation of this 

---------------------------------

Also, two other things that aren't _super_ important, but would be small improvements:

1. Instead of setting `jailbreak = true;` here in `hackage-packages.nix`, you can instead do `gitit = doJailbreak super.gitit` in the `configuration-common.nix` file like you did in https://github.com/NixOS/nixpkgs/pull/107274.
2. Please remove `gitit` from the `broken-packages` list in `configuration-hackage2nix.yaml` like in https://github.com/NixOS/nixpkgs/pull/107274.

The reason for these two changes is so that someone _could_ re-run `hackage2nix` on the release-20.09 branch, and have this `hackage-packages.nix` file regenerated exactly like it currently is.

(Sorry, I realize my explanation of this wasn't good enough in your previous PR!)
