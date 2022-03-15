From: "cwyc" <cwyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gdk-pixbuf: multiple module files
Date: Tue, 15 Mar 2022 08:19:39 +0000
Message-ID: <153275.c1067691709@nixpkgs.nixlore.dev>
In-Reply-To: <153275@nixpkgs.nixlore.dev>
References: <153275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153275#issuecomment-1067691709
X-GitHub-Login: cwyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I share your concern about the robustness of the patch. With some tests, hopefully we'll have a better idea of its vulnerabilities.
Though it seems to me like the code is somewhat resilient to loading multiple files. The module loading procedure loads a number of [builtin modules](https://gitlab.gnome.org/GNOME/gdk-pixbuf/-/blob/master/gdk-pixbuf/gdk-pixbuf-io.c#L673) before reading `loaders.cache`. And in [`gdk_pixbuf_io_init_modules`](https://gitlab.gnome.org/GNOME/gdk-pixbuf/-/blob/master/gdk-pixbuf/gdk-pixbuf-io.c#L412), it expects modules to possibly already exist in `file_formats` prior to invocation. 
Of course, upstream still assumes a single loaders.cache, so the internal interfaces can change at any time.

---

About --suffix, I think (?) later entries in $GDK_PIXBUF_MODULE_FILE have precedence.
The loop calls [gdk_pixbuf_io_init_modules](https://gitlab.gnome.org/GNOME/gdk-pixbuf/-/blob/master/gdk-pixbuf/gdk-pixbuf-io.c#L378) for each file in order, which then [prepends](https://gitlab.gnome.org/GNOME/gdk-pixbuf/-/blob/master/gdk-pixbuf/gdk-pixbuf-io.c#L424) loaders from the file to [file_formats](https://gitlab.gnome.org/GNOME/gdk-pixbuf/-/blob/master/gdk-pixbuf/gdk-pixbuf-io.c#L169). So the order in file_formats is reversed from that of $GDK_PIXBUF_MODULE_FILE. 
[_gdk_pixbuf_get_module](https://gitlab.gnome.org/GNOME/gdk-pixbuf/-/blob/master/gdk-pixbuf/gdk-pixbuf-io.c#L885) then selects which module to load by iterating through file_formats in order. 
If it's built with GDK_PIXBUF_USE_GIO_MIME, it [selects](https://gitlab.gnome.org/GNOME/gdk-pixbuf/-/blob/master/gdk-pixbuf/gdk-pixbuf-io.c#L918) the first module in file_formats with a matching MIME type.
If it's built without MIME support, then it searches the entire list for the module with the best ["score"](https://gitlab.gnome.org/GNOME/gdk-pixbuf/-/blob/master/gdk-pixbuf/gdk-pixbuf-io.c#L944). [Comparison](https://gitlab.gnome.org/GNOME/gdk-pixbuf/-/blob/master/gdk-pixbuf/gdk-pixbuf-io.c#L945) is done with a > rather than a >=, so if multiple modules provide the highest score, the earliest encountered will remain the selected maximum.

In any case, the opposite precedence behavior seems to be the standard, and I agree modules included with the package should have precedence. So I'll change it to --prefix, and edit the patch to process the path in reverse order.

---

I wonder if packaging procedures will have to change.
I can think of these behaviours that packages rely on:
- when gdk-pixbuf or librsvg is added to buildInputs, its setupHook loads its loaders.cache to the build environment $GDK_PIXBUF_MODULE_FILE
- when both are added to buildInputs, their setupHooks work out the conflict, and the functionality of both appears
- wrapGAppsHook takes $GDK_PIXBUF_MODULE_FILE in the build environment as what it should include with the executable.
	- There may be an expectation that including the package in buildInputs is all that's needed to gain loader support, disregarding the role of wrapGAppsHook
- the librsvg loaders.cache contains the standard gdk-pixbuf loaders as well.
	- Though apps typically include both as dependencies, when manually constructing a wrapper, only librsvg's loaders.cache is set.
- obviously, the library should work with only one loaders.cache in $GDK_PIXBUF_MODULE_FILE

Seeing how many gtk programs there are, I imagine they behaviours have to stay. But it doesn't really indicate how we should design the interface for packaging more-than-one loaders.cache.

Should we make all loader packages have setupHooks that append to $GDK_PIXBUF_MODULE_FILE, just like shared libraries do to $LD_LOADERS_PATH? But unlike shared libraries, modules often overlap: do we then need a way to specify their order?

Though the vast majority of programs just need the standard librsvg/gdk-pixbuf to render GTK icons. Perhaps wrapGAppsHook can include them automatically, packages not directly calling gdk-pixbuf no longer need to explicitly include them in buildInputs (but it doesn't hurt), packages needing other loaders can manually wrap them (maintaining the librsvg-containing-gdk-pixbuf behaviour), and setupHooks can be eliminated. In any case, users will benefit from the ability to specify their own loaders.
