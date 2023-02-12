From: "milachew" <milachew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `nix.gc.automatic`: default to true
Date: Sun, 12 Feb 2023 11:25:18 +0000
Message-ID: <120759.c1427007150@nixpkgs.nixlore.dev>
In-Reply-To: <120759@nixpkgs.nixlore.dev>
References: <120759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120759#issuecomment-1427007150
X-GitHub-Login: milachew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the garbage collector itself with default settings, as just a service that runs automatically sometime there, **is wrong**.

There is too much built around it because of the structure of NixOS, from the rollback capability to the temporary, possibly large packages that are once there downloaded via nix-shell.

I think it would be much more correct to run the garbage collector according to a certain script. For example:
- rely on the number of days of the working generation
- start collecting garbage when a certain number of generations is reached _(I don't think anyone will object here, but having 20-50 generations to roll back when you hit an unbootable system, for example, hardly solves anything. About 10 , i think, is enough)_
- start collecting garbage when it reaches a certain-occupied space and clean up to a certain free space _(say, as soon as_0.5 is occupied by `/nix/store`, start cleaning up to 0.2)._

In any case, automating something like a garbage collector in the most optimal way **will really bring NixOS one step closer to a system that "just works" for non-technical or lazy user :)**
___
Also, please note that even if you achieve the default garbage-collector, you will need to decide what to do with the default boot items.

At the moment you [need to manually run](https://nixos.wiki/wiki/Overview_of_the_NixOS_Linux_distribution#Generations) the `nixos-rebuild switch` after the garbage-collector. **Otherwise the boot menu will contain items which have been deleted.**

Therefore, after this automatic garbage removal, it will need to clear the boot items as well. And until this is done, I personally don't see the point of an automatic garbage collector for ordinary users.
