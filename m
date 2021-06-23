From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade mint from 0.11.0 to 0.12.0
Date: Wed, 23 Jun 2021 08:18:16 +0000
Message-ID: <119348.c866632423@nixpkgs.nixlore.dev>
In-Reply-To: <119348@nixpkgs.nixlore.dev>
References: <119348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119348#issuecomment-866632423
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fork nixpkgs and clone it
Checkout a new branch

Take the latest ver and replace the version in https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/mint/default.nix
 https://github.com/mint-lang/mint/releases

Replace the sha256 with 52 zeroes ( easy to do in vim 52i0<esc> )

`nix-build '.'  -A mint` in nixpkgs then copy the sha256 it gives you and replace the zeroes with it

cd to the mint dir, run `nix-shell -p crystal2nix --run crystal2nix`, move the .nix file you get in to the same dir as the mint default.nix

`nix-build '.'  -A mint` again, if it works then create a commit and a pr

If you need to edit the commit https://git-rebase.io/#fixup
