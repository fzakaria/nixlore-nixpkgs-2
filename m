From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hepmc3: 3.2.0 -> 3.2.2
Date: Sat, 04 Jul 2020 00:03:50 +0000
Message-ID: <92078.c653698238@nixpkgs.nixlore.dev>
In-Reply-To: <92078@nixpkgs.nixlore.dev>
References: <92078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92078#issuecomment-653698238
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me summarize my understanding of the situation.

The python interpreter propagation originally added 6 years ago in ab423e636777c558854da61e284703b2ddc9999e and its original purpose for introducing it was for convenience of use in nix-shell. It is currently implemented as:

https://github.com/NixOS/nixpkgs/blob/f6ef771ab905608a9894fdd0439479f29880b6e6/pkgs/development/interpreters/python/mk-python-derivation.nix#L144

As we can see, it affects only python packages defined using the `buildPythonPackage`, so, for example, `python3Packages.numpy` will propagate `python3`, but `python3Packages.yoda` will not. Hence:

> You can never expect `nix-shell -p python37Packages.numpy` to work because Python packages don't necessarily propagate the interpreter. In a build it means explicitly adding `python37` to `buildInputs`or, in case of `nix-shell`, adding the corresponding `-p python37`. Having said that, that's still an unsupported way of working.

Then, I think, the @jonringer 's original concern was that one does not expect  a package referred to as `root` to propagate a specific `python` package version (unlike a hypothetical `python3Packages.root` which would at least clearly indicate a version).

> About the propagation one can say it's bad either way. If we propagate, packages may get `numpy` when they don't want it (hence we should avoid propagation altogether), however, if we don't, we break Python packages that depend on this package requiring `numpy`.

I actually was not worried too much because if someone is using a ROOT API which returns a numpy array (like `ROOT.RDataFrame(tree).AsNumpy()`), they are very likely to do some sort of processing for it, at that point including the `python3Packages.numpy` explicitly in the environment becomes a reasonable thing to do. What I had in mind was that one wants to have the *same* numpy as was used by ROOT, but perhaps this would be better achieved by adding `inherit (python.pkgs) numpy` to the expression for ROOT (I suppose, this is what @jonringer was suggesting in https://github.com/NixOS/nixpkgs/pull/92078#issuecomment-653182950) and the using it as `buildInputs = [ root root.numpy ];`.

> Clearly, this issue should be fixed in a proper way and it's on the todo list (the `passthru` idea with a custom propagation logic).

I don't know, but I am curious what other kind of propagation we could do.

Overall it doesn't seem like the interpreter propagation feature is doing much good for us. It doesn't seem to be mentioned in the manual (which, contrary to the common practice, is heavily biased towards using `python.withPackages`), and I'm not aware of anyone actually advertising or using it. It works, but not always. Perhaps we should consider deprecating it.

I also would like to mention the case when the python interpreter binaries are not needed at all. For example, Blender is linking to the interpreter directly and needs to import and depend on python packages like `numpy`.
