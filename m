From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add scipy and pyyaml to FreeCAD, fix vtk8 build on gcc10
Date: Sun, 10 Jan 2021 11:42:03 +0000
Message-ID: <108424.c757461980@nixpkgs.nixlore.dev>
In-Reply-To: <108424@nixpkgs.nixlore.dev>
References: <108424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108424#issuecomment-757461980
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I finally found some time to (hopefully) close this.... (thanks for your inputs all)

So I added the `Qt5.15`  patch to `vtk8` and the `gcc10` patch additionally to `vtk7`, all worked for me.

On a side note (remember, nix noob here), it took me a while to figure out to actually find how to have `enableQt` correctly evaluated. I did this by (in my `nixpgs` clone dir) executing:

```
nix-env -f . -iA vtkWithQt5
```

A few other issues for which I couldn't find clear answers:

- after once successfully installing a package, I cannot force it to build from source anymore with `nix-env` and `nix-build` (even when removing and calling `nix-collect-garbage`)
- is there a way to set a flag like `enableQt true` directly on the command line while invoking `nix-env`  or `nix-build`? I tried with `--arg` but it apparently overrides everything and complains about all other needed envs not set.
- I tried to read some about `nix-shell`, but didn't get it to work for experimental builds of `vtk`, and I didn't find a brief/focused enough doc/tutorial for my time budget (all docs have approaches involving different config files, and what is challenging in most docs is the fact that it is almost never clearly indicated to which files certain code-blocks belong). Any pointers?
- I have seen that `enableQt` is set in `all-packages`, which is apparently included somewhere (indirectly) from `default.nix` 
    - is this the preferred way to provide overrides?
    - how to specify a temporary override / temporarily include a `.nix` providing such an override **along** the normal default behaviour (`default.nix`) **without** explicitly including it in a top-level `.nix` file? (I would be making temporary changes to files even though I just want a one-time behaviour)
