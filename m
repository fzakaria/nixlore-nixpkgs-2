From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dconf2nix: init at 0.5.0
Date: Sat, 08 Aug 2020 08:26:41 +0000
Message-ID: <94891.rc467390461@nixpkgs.nixlore.dev>
In-Reply-To: <94891.rc467349047@nixpkgs.nixlore.dev>
References: <94891@nixpkgs.nixlore.dev> <94891.rc467349047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94891#discussion_r467390461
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

If you don't upload to Hackage, it will probably be more work for you to maintain it here in nixpkgs, but as long as you're willing to deal with that extra work, it is fine.

Check out how `haskellPackages.spago` is packaged in nixpkgs, and model the packaging for `dconf2nix` on that.  Spago is another tool written in Haskell that is not on Hackage.
