From: "dixslyf" <dixslyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-cursors: init at 0.2.0
Date: Mon, 24 Oct 2022 15:47:16 +0000
Message-ID: <195221.c1289236517@nixpkgs.nixlore.dev>
In-Reply-To: <195221@nixpkgs.nixlore.dev>
References: <195221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195221#issuecomment-1289236517
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, just a friendly note, I had actually already made a pull request for catppuccin-cursors last month in #191058. It's my first contribution to nixpkgs, so I would be happy if it got merged. Our pull requests basically do the same thing just in slightly different ways, though we use different versioning. I believe `0.2.0` actually refers to the version of the catppuccin color scheme, and not catppuccin-cursors, which doesn't use any versioning itself. Hence, I used `unstable-YYYY-MM-DD` as suggested in the nixpkgs manual.

> > Also when splitting it probably nice to namespace them like pkgs.catpuccin-cursors.frappe-blue or something like that right?
> 
> Sure, that should work. You could have one function with two parameters underlying those derivations. It looks like upstream’s Makefile isn’t readily modular like that, though. It just calls out to `build.sh` and builds everything in one go. However, it should still be possible to build all the variants in one go in one big derivation, but then copy parts of the output into separate derivations.

This does indeed seem possible using [multiple-output packages](https://nixos.org/manual/nixpkgs/stable/#sec-multiple-outputs-). In fact, [comixcursors](https://github.com/NixOS/nixpkgs/blob/4a177de7f287d10dd889063b86bc9c54d3029606/pkgs/data/icons/comixcursors/default.nix) does this and can be used as a reference. I don't mind having a stab at this.
