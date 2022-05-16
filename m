From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.fast-tags is marked broken but builds successfully
Date: Mon, 16 May 2022 04:12:04 +0000
Message-ID: <172843.c1127195975@nixpkgs.nixlore.dev>
In-Reply-To: <172843@nixpkgs.nixlore.dev>
References: <172843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172843#issuecomment-1127195975
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mpickering Basically the process is to remove this line:

https://github.com/NixOS/nixpkgs/blob/f9f5c9c8d49d879590aeddcdcb3089c932fc3020/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml#L1407

Then run `./maintainers/scripts/haskell/regenerate-hackage-packages.sh` in order to regenerate `hackage-packages.nix`.  Send a PR to the `haskell-updates` branch with those changes.
