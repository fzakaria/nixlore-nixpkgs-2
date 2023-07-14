From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: support adding additional compatibility packages
Date: Fri, 14 Jul 2023 16:34:55 +0000
Message-ID: <189398.c1636103351@nixpkgs.nixlore.dev>
In-Reply-To: <189398@nixpkgs.nixlore.dev>
References: <189398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189398#issuecomment-1636103351
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`steamtinkerlaunch` does not provide those files at all at the moment, so its not suitable at all, right?
So on my opinion the derivation should then provide those files, if it should be used that way. 
The only question for me is here: where should a derivation place the two .vdf files. I have updated my proton-ge in my flake quite naively to drop everything in `$out/opt` and then have those two files placed at `$out/bin` (nothing else) and it picks up the runtime correctly. 

I had to patch obviously the .vdf to be correct for that install, but that would be a easy job for a nix derivation.
So i am just not sure to use `makeBinPath` atm, as it makes not much sense for me to place those  files under `$out/bin`

That is at least my thinking about the situation.
