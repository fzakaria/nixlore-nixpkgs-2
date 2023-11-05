From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Sun, 05 Nov 2023 01:34:41 +0000
Message-ID: <105910.c1793602386@nixpkgs.nixlore.dev>
In-Reply-To: <105910@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#issuecomment-1793602386
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i thought that switching to specific generation is acheived by: `/nix/var/nix/profiles/system-N-link/bin/switch-to-configuration switch` where `N` is the generation to switch to.

Yes, I think so. This PR is equivalent to
```bash
sudo nix-env --switch-generation N -p /nix/var/nix/profiles/system
sudo /nix/var/nix/profiles/system/bin/switch-to-configuration switch
```
because that is also the way it was implemented for `--rollback`. I am not 100% sure about the implications - it might just be the use of a couple of programs from the later (potentially broken) generation if I am not mistaken. But maybe this is indeed just too complex for this and the reason it was used for `--rollback` was not to duplicate the logic of "How to find the previous generation?" in nixos-rebuild and nix-env 🤔 Someone with a better understanding of the details should probably take a close look at it...

> Is this thread about adding a more convenient syntax

Yes, I think having an easier syntax would be better than the current way (and also more discoverable, especially as soon as you add things like different profiles/specialisations).
> for example to switch to generation 5: `nixos-rebuild switch --rollback 5` ?

 I considered your suggested syntax, but I think it is a bit ambiguous if you want to rollback to a specific generation (as is the intention here) or a relative amount (so in your case e.g. from generation 100 to 95). That is why I thought a different syntax is more precise and it is also the one Eelco suggested: https://github.com/NixOS/nixpkgs/pull/105910#issuecomment-753948794
