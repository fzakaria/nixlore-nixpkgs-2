From: "wearemnr" <wearemnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: nixos-rebuild fails with memory allocation for gzip -d
Date: Mon, 24 May 2021 13:36:58 +0000
Message-ID: <124215.c847048019@nixpkgs.nixlore.dev>
In-Reply-To: <124215@nixpkgs.nixlore.dev>
References: <124215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124215#issuecomment-847048019
X-GitHub-Login: wearemnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can confirm that the solution from worldofpeace (`nix.sandboxPaths = [ "/bin/sh=${pkgs.bash}/bin/sh" ];`) has fixed the problem for me - so far at least (thanks for the hint @mdevlamynck)

Also I can confirm (`nix.sandboxPaths = [ "/bin/sh=${pkgs.bash}/bin/sh" ];`) solved almost same issue for me...

I had something like...
`
building the system configuration...
system-path> created 8688 symlinks in user environment
system-path> install-info: Cannot allocate memory for gzip -d
error: builder for '/nix/store/ixc1zymaf5pgvd56gv3hm128pdx4m50c-system-path.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/y4kljqbyb3g0vdywlhaf3rq8q6gs6zr9-nixos-system-nixos-21.05.20210523.900115a.drv' failed to build
error: getting status of '/tmp/nixos-rebuild.bF5ER4/result': No such file or directory
`
