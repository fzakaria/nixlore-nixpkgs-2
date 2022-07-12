From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `documentation.nixos.includeAllModules = true` causes infinite recursion
Date: Tue, 12 Jul 2022 10:25:47 +0000
Message-ID: <181009.c1181590208@nixpkgs.nixlore.dev>
In-Reply-To: <181009@nixpkgs.nixlore.dev>
References: <181009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181009#issuecomment-1181590208
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The infinite recursion still persists e.g. on kartoffel. I added: restic-exporter.nixosModules.default below [this line](https://github.com/pinpox/nixos/blob/main/flake.nix#L154) and removed the import in all other places.
> 
> that's what we did and it eval'd fine. 

I pushed to a separate branch with the changes so we can ben 100% sure to run the same code 
https://github.com/pinpox/nixos/tree/test-recursion

```
✦ ~/code/github.com/pinpox/nixos test-recursion
❯ nix eval --raw '.#nixosConfigurations.kartoffel.config.system.build.toplevel'
error: infinite recursion encountered

       at /nix/store/a885zpv9ys2p2x7qnzqvxlsy321mclip-source/lib/modules.nix:491:28:

          490|         builtins.addErrorContext (context name)
          491|           (args.${name} or config._module.args.${name})
             |                            ^
          492|       ) (lib.functionArgs f);
(use '--show-trace' to show detailed location information)
```
