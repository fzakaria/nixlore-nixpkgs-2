From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhall-json, dhall-lsp-server, dhall-yaml: unmark as broken
Date: Wed, 13 Jan 2021 00:05:41 +0000
Message-ID: <109126.rc556176952@nixpkgs.nixlore.dev>
In-Reply-To: <109126@nixpkgs.nixlore.dev>
References: <109126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109126#discussion_r556176952
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -73198,7 +73198,6 @@ self: {
>         description = "Convert between Dhall and JSON or YAML";
>         license = stdenv.lib.licenses.bsd3;
>         hydraPlatforms = stdenv.lib.platforms.none;
> -       broken = true;

@mcwitt Thanks for making the effort to fix this.

Unfortunately this file `hackage-packages.nix` is regenerated automatically once a day based on the `configuration-hackage2nix.yaml` file.  You'll have to remove these three packages from the `broken-packages` section in that file.

Once you do this, I can merge this PR in.
