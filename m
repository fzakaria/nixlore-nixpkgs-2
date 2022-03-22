From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: init at 17.4.3
Date: Tue, 22 Mar 2022 21:10:14 +0000
Message-ID: <152113.c1075642604@nixpkgs.nixlore.dev>
In-Reply-To: <152113@nixpkgs.nixlore.dev>
References: <152113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152113#issuecomment-1075642604
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have successfully activated Resolve Studio now.
> 
> The problem is that Resolve tries to create its license file in the Nix store, which is owned by root and read-only, and this operation fails. I am not sure what a good solution is? I did a nasty workaround of `chown` and `chmod` directly on the Resolve store path.
> 
> Since the license activation is stored in the Nix store (and not in `$HOME/.local/share/DavinciResolve` with the rest of the state) I am concerned that I might have to re-activate every time I run the Nix derivation. The license only entitled me to two activations. We will see...

This should be solvable by using `extraBwrapArgs` and a `wrapProgram` invocation (to `mkdir -p` them before launch) as I mention in my review above -- since DaVinci Resolve is launched in a bubblewrap chroot and not actually in the Nix store location, if you just change the bubblewrap invocation to bind writable locations to the right places it should work properly and not be erased on update.
