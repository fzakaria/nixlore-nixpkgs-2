From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optifinePackages: update versions, refactor version generation
Date: Tue, 20 Sep 2022 17:38:25 +0000
Message-ID: <192041.c1252690416@nixpkgs.nixlore.dev>
In-Reply-To: <192041@nixpkgs.nixlore.dev>
References: <192041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192041#issuecomment-1252690416
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome! Glad to hear this is going well!

> * You should set `passthru.updateScript` so that this can be automatically updated.
> * Should also make sure that the updater runs from the [maintainer script](https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/update.nix). It has a bit of trouble when the updater isn't meant to be used from nixpkgs root IIRC.

I think I did it. The script can now be run with `nix-shell ./maintainers/scripts/update.nix --argstr package optifinePackages.optifine-latest`, but please help check in case I missed anything. :P

> * Maybe this could automatically write a commit message, if its not too much trouble? That's not a blocker for this PR, just something I think would be nice since comparing all versions by hand seems a bit tedious.

Absolutely! I made it so that the script now generates a `versions.log` file with nix-style commit summary, alongside `versions.json`. The code part is a bit verbose but it will do. Hope it helps!
