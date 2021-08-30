From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't recompile xmonad.
Date: Mon, 30 Aug 2021 16:52:54 +0000
Message-ID: <133455.c908507938@nixpkgs.nixlore.dev>
In-Reply-To: <133455@nixpkgs.nixlore.dev>
References: <133455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133455#issuecomment-908507938
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I'm not using services.xserver.windowManager.xmonad.config. Also I'm not executing ghci from the command line, I'm just trying to recompile with the "modMask + Q" shortcut xmonad provides. I can run `xmonad --recompile` instead but it's the same story. How should I tell ghc which packages to use with this method? Not even `xmonad` gets loaded although it seems to be available as @sternenseemann pointed out.

Running `nix-shell -p 'haskellPackages.ghcWithPackages (ps: with ps; [ xmonad xmonad-contrib ])' --run ghci` yields:
```
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)

at «string»:1:13:

1| with import <nixpkgs> { }; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (haskellPackages.ghcWithPackages (ps: with ps; [ xmonad xmonad-contrib ])) ]; } ""
             |~

```
Cloning packages inside `~/.xmonad/lib/` also seems to have no effect on this, `xmonad --recompile` still complains with the same errors.
