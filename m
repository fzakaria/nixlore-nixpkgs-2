From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add scipy and pyyaml to FreeCAD, fix vtk8 build on gcc10
Date: Fri, 15 Jan 2021 09:30:14 +0000
Message-ID: <108424.c760779992@nixpkgs.nixlore.dev>
In-Reply-To: <108424@nixpkgs.nixlore.dev>
References: <108424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108424#issuecomment-760779992
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding your questions:


> On a side note (remember, nix noob here), it took me a while to figure out to actually find how to have `enableQt` correctly evaluated. I did this by (in my `nixpgs` clone dir) executing:
> 
> ```
> nix-env -f . -iA vtkWithQt5
> ```
> 
> A few other issues for which I couldn't find clear answers:
> 
>     * after once successfully installing a package, I cannot force it to build from source anymore with `nix-env` and `nix-build` (even when removing and calling `nix-collect-garbage`)

This is probably because it's in an older generation of your profile, which is kept around so that you can roll back. You can delete these using e.g. `nix-collect-garbage --delete-older-than 2d`. That said, there isn't much point in rebuilding from source again, since the result will be the same — unless you've made changes to the expression, in which case the derivation will be different and nix will thus rebuild it :)

>     * is there a way to set a flag like `enableQt true` directly on the command line while invoking `nix-env`  or `nix-build`? I tried with `--arg` but it apparently overrides everything and complains about all other needed envs not set.

`--arg` as you used it here will pass arguments to the top-level nixpkgs function. The easiest way would probably be to build an expression, for example: `nix-build -E '(import ./nixpkgs {}).vtk_7.override {enableQt = true;}`.

nix-env behaves differently with `-E` and it's weird, so I'd suggest using `nix-build` followed by `nix-env -i ./result`, or writing your expression to a file and installing it with `nix-env -f my-vtk.nix -i`.


>     * I tried to read some about `nix-shell`, but didn't get it to work for experimental builds of `vtk`, and I didn't find a brief/focused enough doc/tutorial for my time budget (all docs have approaches involving different config files, and what is challenging in most docs is the fact that it is almost never clearly indicated to which files certain code-blocks belong). Any pointers?

If you want a shell containing vtk_8 from your nixpkgs, run `nix-shell -p vtk_8 -I nixpkgs=path/to/your/nixpkgs`. If you want a shell for building vtk manually, run `nix-shell path/to/your/nixpkgs -A vtk_8`.
 
>     * I have seen that `enableQt` is set in `all-packages`, which is apparently included somewhere (indirectly) from `default.nix`
>       
>       * is this the preferred way to provide overrides?
>       * how to specify a temporary override / temporarily include a `.nix` providing such an override **along** the normal default behaviour (`default.nix`) **without** explicitly including it in a top-level `.nix` file? (I would be making temporary changes to files even though I just want a one-time behaviour)

See the nix-build command above, if you want this to apply globally you could use an [overlay](https://nixos.org/manual/nixpkgs/stable/#chap-overlays) like `self: super: { my_vtk = super.vtk_9.override { enableQt = true; }; }`, then install my_vtk as you would otherwise install vtk_9 or similar.
