From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `keyd` only remaps laptop keyboard
Date: Wed, 17 May 2023 06:55:01 +0000
Message-ID: <226346.c1550849891@nixpkgs.nixlore.dev>
In-Reply-To: <226346@nixpkgs.nixlore.dev>
References: <226346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226346#issuecomment-1550849891
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still a bit new to Nix, and couldn't find out how to update the packages repository. Since I'm using Home-manager with a flake, I thought that rebuilding might do the trick but it doesn't seem to be the case, nor did `nix-channel --update`. How would I update `nixpkgs` itself?

Before rebuilding you need to update your flake.lock file.
If you are using flakes, these 2 commands will do the trick:
`sudo nix flake lock --update-input nixpkgs`[^1] - This command updates your flake.lock file so the next update will use the new packages. You can also use `sudo nix flake update` to update all inputs from flake.nix not only nixpkgs but also external flakes. In this case, both are correct.
`sudo nixos-rebuild switch --flake .#flakename` - this command rebuilds the system with respect to the flake.lock file. You can `test` instead of `switch` to temporarily test the changes and if everything works correctly - switch.

[^1]: https://discourse.nixos.org/t/how-to-update-a-single-flake-input/13584/6
