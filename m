From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dconf2nix: init at 0.5.0
Date: Sat, 08 Aug 2020 02:12:58 +0000
Message-ID: <94891.rc467349047@nixpkgs.nixlore.dev>
In-Reply-To: <94891.patch.b987a31379e6@nixpkgs.nixlore.dev>
References: <94891@nixpkgs.nixlore.dev> <94891.patch.b987a31379e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94891#discussion_r467349047
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix
> @@ -10,6 +10,8 @@ self: super: {
>    multi-ghc-travis = throw ("haskellPackages.multi-ghc-travis has been renamed"
>      + " to haskell-ci, which is now on hackage");
>  
> +  dconf2nix = self.callPackage ../tools/haskell/dconf2nix { };

Rather than trying to build this package as a `non-hackage-package`, it would be easier for us if you were to just release it to Hackage.

If `dconf2nix` was released to Hackage, then the Haskell tooling here in Nixpkgs will pull in the latest version every time you make a new release to Hackage.  In most cases, you won't have to do anything to maintain it here in nixpkgs.  It will just be available by default.

Also, releasing to Hackage generally helps the wider Hackage community, since non-nixpkg users have an easy way to get your package.
