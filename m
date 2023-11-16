From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Thu, 16 Nov 2023 15:01:21 +0000
Message-ID: <249464.c1814627200@nixpkgs.nixlore.dev>
In-Reply-To: <249464@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#issuecomment-1814627200
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> ```
> nix-shell --pure -p 'let pkgs = (import ./. {}); in pkgs.kicad.override {addons=[pkgs.kicadAddons.kikit pkgs.kicadAddons.kikit-library];}'
> ```
> 
> To be clear, when that succeeds, you'd have a `./result/bin/kicad` that should have kikit included. You should also have a `./result/bin/pcbnew` that should work just fine, because of the magic of Nix.

Sorry, @yaqwsx. I mislead you with the paragraph above. `nix-build` produces a `result` directory. `nix-shell`, however, places you in a shell where the executables of the built packages are in the PATH. So, after running a `nix-shell`, don't execute `./result/bin/kicad`. Instead, execute `kicad`.
