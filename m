From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: file 'REPEAT' was not found in the Nix search path
Date: Wed, 16 Mar 2022 20:33:00 +0000
Message-ID: <163374.c1069598111@nixpkgs.nixlore.dev>
In-Reply-To: <163374@nixpkgs.nixlore.dev>
References: <163374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163374#issuecomment-1069598111
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ppenguin I was able to get around this by adding ~/empty.nix with just `""` in it and doing:

`nix-env -I REPEAT=$HOME/empty.nix`

or

`NIX_PATH=$NIX_PATH:REPEAT=$HOME/empty.nix ...`

Also worth noting that after I did this and upgraded my user profile and system, I no longer have `<REPEAT>` in my manifest, and nix-env is back to working like normal.  I'm not 100% sure what fixed it.
