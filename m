From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: null package
Date: Mon, 23 May 2022 00:58:11 +0000
Message-ID: <174032.c1134046009@nixpkgs.nixlore.dev>
In-Reply-To: <174032@nixpkgs.nixlore.dev>
References: <174032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174032#issuecomment-1134046009
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sounds like this could cause some interesting issues sweat_smile

Just for curiosity sake, what kind of issues?

----

> > The initial use-case is when doing nix-shell wrappers that cause problems if it doesn't specify any `-p` flag so one could `-p null`
> 
> But this already works, because you can just put the literal `null` value into `buildInputs`. I use it regularly and lots of nixpkgs depends on it working. I also learned the other day that you can just `nix-shell -p` to get a shell with no dependencies.

HMMM #TIL

```
lucasew@acer-nix ~/.dotfiles 1$ nix-shell -p -p nodejs
Shell setup complete!

[nix-shell:~/.dotfiles]$ node
Welcome to Node.js v16.15.0.
Type ".help" for more information.
> 

[nix-shell:~/.dotfiles]$ 
exit
lucasew@acer-nix ~/.dotfiles 0$ 

```
