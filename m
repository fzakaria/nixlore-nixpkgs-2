From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Beat singularity-tools up to shape
Date: Wed, 19 Apr 2023 07:59:48 +0000
Message-ID: <177908.c1514302684@nixpkgs.nixlore.dev>
In-Reply-To: <177908@nixpkgs.nixlore.dev>
References: <177908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177908#issuecomment-1514302684
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> _I'm sorry for the long absence, my priorities had shifted somewhat_
> 
> @dmadisetti On the high-level I've exactly one pain-point, and that is an unsolved (underinvested) use-case:
> 
> * [ ]  I want to use singularity to bind-mount `/nix/store` on a cluster that doesn't support user namespaces nor overlayfs, but has a setuid singularity binary
> * [ ]  I want to ship a pre-built Nix in a singularity image
> * [ ]  I want to be able to build that image using Nix, e.g. via `singularity-tools.buildImage`
> 
> I think I might give this a shot again. The issues I had were:
> 
> * [ ]  As I said, cluster's singularity installation doesn't come with `--overlay` enabled, so I have to use `--bind`
> * [ ]  Using `--bind /tmp/blah:/nix/store` hides the container's `/nix/store` -> `singularity run` fails unable to locate the sym-linked `sh` and such.
> * [ ]  Because `singularity-tools.buildImage` doesn't give user full control over `contents`,  I cannot easily replace the whole thing with static coreutils and a static Nix
> 
> Shouldn't be hard to alleviate

It's a bit hacky but I think this achieves your goals:
```
singularity-tools.buildImage {name = "minimal-nix"; runAsRoot = "${rsync}/bin/rsync -a ${pkgsStatic.nix}/ ./";}
```
