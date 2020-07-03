From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hepmc3: 3.2.0 -> 3.2.2
Date: Fri, 03 Jul 2020 15:46:55 +0000
Message-ID: <92078.c653603381@nixpkgs.nixlore.dev>
In-Reply-To: <92078@nixpkgs.nixlore.dev>
References: <92078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92078#issuecomment-653603381
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I would really like some clarification on what is our stance on interpreter propagation before starting changing things back and forth.

You can never expect `nix-shell -p python37Packages.numpy` to work because Python packages don't necessarily propagate the interpreter. In a build it means explicitly adding `python37` to `buildInputs`or, in case of `nix-shell`, adding the corresponding `-p python37`. Having said that, that's still an unsupported way of working.

About the propagation one can say it's bad either way. If we propagate, packages may get `numpy` when they don't want it (hence we should avoid propagation altogether), however, if we don't, we break Python packages that depend on this package requiring `numpy`. Clearly, this issue should be fixed in a proper way and it's on the todo list (the `passthru` idea with a custom propagation logic).

> If I had the following shell.nix:
> ....
> I would expect to have python37 as my python interpreter, and for root to not bleed into my environment.

That is something you cannot expect because `nix-shell` and `mkShell` run setup hooks, it's a tool for reproducing a build environment after all. I don't think we should be optimizing for that type of use, despite it being very common.

Now I don't know how these tools use `numpy`, but from what I understood I think it makes sense to ensure they both get build with the same interpreter version. But not propagating `numpy` is something I have a mixed opinion on.
