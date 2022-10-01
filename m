From: "hllizi" <hllizi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mintestWithMods: add -- Minetest bundled with mods
Date: Sat, 01 Oct 2022 09:45:56 +0000
Message-ID: <189724.rc985078610@nixpkgs.nixlore.dev>
In-Reply-To: <189724.rc980785604@nixpkgs.nixlore.dev>
References: <189724@nixpkgs.nixlore.dev> <189724.rc980785604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189724#discussion_r985078610
X-GitHub-Login: hllizi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minetest/mods/build-minetest-mod.nix b/pkgs/games/minetest/mods/build-minetest-mod.nix
> @@ -0,0 +1,33 @@
> [...]
> +      path ? ".",
> +      addonInfo ? null,
> +      ...
> +    }:
> +    stdenv.mkDerivation (attrs // {
> +        name = namePrefix + name;
> +        nativeBuildInputs = [];
> +        inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;

But the inherits apparently are redundant, that's my point. `inherit preInstall` means `preInstall = preInstall`. `preInstall`on the right of the assignment is `attrs.preInstall`. And then something like `attrs // {inherit preInstall;}` equals `attrs // {preInstall = attrs.preInstall;}` which is just `attrs`.

Am I missing anything? As I said, I copy/pasted this part from https://github.com/nix-community/home-manager/blob/master/modules/programs/vim.nix, which does a similar job for vim plugins, and didn't bother much anymore once it worked.
