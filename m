From: "benpye" <benpye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: init at 17.4.3
Date: Sat, 02 Apr 2022 04:37:00 +0000
Message-ID: <152113.c1086544433@nixpkgs.nixlore.dev>
In-Reply-To: <152113@nixpkgs.nixlore.dev>
References: <152113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152113#issuecomment-1086544433
X-GitHub-Login: benpye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I have successfully activated Resolve Studio now.
> > The problem is that Resolve tries to create its license file in the Nix store, which is owned by root and read-only, and this operation fails. I am not sure what a good solution is? I did a nasty workaround of `chown` and `chmod` directly on the Resolve store path.
> > Since the license activation is stored in the Nix store (and not in `$HOME/.local/share/DavinciResolve` with the rest of the state) I am concerned that I might have to re-activate every time I run the Nix derivation. The license only entitled me to two activations. We will see...
> 
> This should be solvable by using `extraBwrapArgs` and a `wrapProgram` invocation (to `mkdir -p` them before launch) as I mention in my review above -- since DaVinci Resolve is launched in a bubblewrap chroot and not actually in the Nix store location, if you just change the bubblewrap invocation to bind writable locations to the right places it should work properly and not be erased on update.

`extraBwrapArgs` should work for exactly this sort of thing. I made the PR to add that to support ISE - though the derivation for ISE itself isn't in nixpkgs and I'm waiting for the next release to switch to the in-tree version. This is what I needed to do there - https://github.com/benpye/nix-fpga-tools/blob/9d90f2a29d8beac2388f0a213f8b06f81577f778/pkgs/xilinx-ise/default.nix#L53 - it should be possible to do the same thing for addons and licensing for Resolve, maybe to a directory in `/etc` or `/var/lib`?
