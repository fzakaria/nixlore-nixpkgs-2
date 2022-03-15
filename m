From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gdk-pixbuf: multiple module files
Date: Tue, 15 Mar 2022 17:27:30 +0000
Message-ID: <153275.c1068254385@nixpkgs.nixlore.dev>
In-Reply-To: <153275@nixpkgs.nixlore.dev>
References: <153275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153275#issuecomment-1068254385
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * There may be an expectation that including the package in buildInputs is all that's needed to gain loader support, disregarding the role of wrapGAppsHook

It is [¿well? documented](https://nixos.org/manual/nixpkgs/stable/#sec-language-gnome) that wrappers are always required.

> * Though apps typically include both as dependencies, when manually constructing a wrapper, only librsvg's loaders.cache is set.

Again, I would not worry about that. It is documented what `wrapGAppsHook` does and people are strongly encourage to use that. If they want to roll their own, they can, but then they are on their own.

> obviously, the library should work with only one loaders.cache in $GDK_PIXBUF_MODULE_FILE

I think `wrapGAppsHook` should have `gdk-pixbuf` in `deps`, like it has `librsvg`.

(Alternately, we might compile the `gdk-pixbuf`’s `loaders.cache` path into the `gdk-pixbuf` library – not sure if that is a good idea since it would not be possible to disable them then.)

> Should we make all loader packages have setupHooks that append to $GDK_PIXBUF_MODULE_FILE, just like shared libraries do to $LD_LOADERS_PATH? But unlike shared libraries, modules often overlap: do we then need a way to specify their order?

Yeah, with the ordering you mention, that will be unpredictable, especially since loaders can get into inputs via `propagatedBuildInputs` of dependencies. Though I wonder how common overlaps actually are, most of the [modules](https://gitlab.gnome.org/federico/gdk-pixbuf-survey/-/blob/7460b546d3f849435f9924f67bf432a2bd732511/src/modules.md) focus on a single format/family. And when there are some overlaps, we do not package those modules anyway.

> Though the vast majority of programs just need the standard librsvg/gdk-pixbuf to render GTK icons. Perhaps wrapGAppsHook can include them automatically, packages not directly calling gdk-pixbuf no longer need to explicitly include them in buildInputs (but it doesn't hurt), packages needing other loaders can manually wrap them (maintaining the librsvg-containing-gdk-pixbuf behaviour), and setupHooks can be eliminated.

Actually, that sounds reasonable too. For convenience, `wrapGAppsHook` could pick up packages from `extraGdkPixbufModules` attribute and completely ignore the `inputs`. The issue would occur when one would want to use the loaders outside the context of a wrapper (e.g. in Nix shell) so we would need to expose the variable to avoid the need for hacks like https://discourse.nixos.org/t/python-qt-woes/11808/2?u=jtojnar.
