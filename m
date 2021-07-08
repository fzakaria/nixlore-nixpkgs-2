From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fltk1{3,4}: refactor
Date: Thu, 08 Jul 2021 13:32:26 +0000
Message-ID: <89929.c876442819@nixpkgs.nixlore.dev>
In-Reply-To: <89929@nixpkgs.nixlore.dev>
References: <89929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89929#issuecomment-876442819
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CMake generates shared libraries with an extra suffix by default, patches -0001-
as based on upstream PR fltk/fltk#21 fix this.

It seems that upstream fixed this.

> CMake switch breaks fltk-config generation, partly addressed in -0002-
patches. Hard references to CC and CXX used at FLTK compile time remain,
needs more patching post-build.

We can do with just `substituteInPlace`, but currently the CC/CXX references remain. These are needed for `fltk-config` which doubles as a compile/link flags printer for using FLTK and compiler/linker wrapper:
```
Options to compile and link an application:
	[-g]              compile the program with debugging information
	[-Dname[=value]]  compile the program with the given define
	[--compile program.cxx]
        [--post program]  prepare the program for desktop use
```

Any suggestions for how to deal with that?

> Some of the propagatedBuildInputs might not be required, I tested some FLTK
applications with only xorgproto and encountered no problems.

I changed the `propagatedBuildInputs` to include anything `fltk-config` tells depending projects to include/link against and removed some very liberally propagated dependencies:
- `xlibsWrapper` is plain discouraged against
  > ```
  > # Avoid using this. It isn't really a wrapper anymore, but we keep the name.
  > xlibsWrapper = callPackage ../development/libraries/xlibs-wrapper {
  > ```
- `libXi` is not required by the returned ldflags, projects that need it & any other X11 library propagated by `xlibsWrapper` should explicitly include them
- `freeglut` was, afaict, included by accident based on the existence of a `--use-glut` flag. FLTK ships a custom GLUT-compatible framework - that's what this setting seems to refers to. Both `--use-gl` and `--use-glut` return the same ldflags to link against `libfltk_gl`, nothing more or less. (on Linux)

Still need to sort out Darwin stuff by testing it locally, haven't had the time yet.

> PDF documentation errors, no clue how to fix (uses `texlive` and some more stuff)

I think I checked and it worked again, but generating both HTML & PDF documentations at the same time was broken now so I only set up the HTML one. I'll see if I can fix that & submit a patch upstream.

---

I added a `fltk-minimal` derivation just to test building FLTK with as few dependencies as possible. Not sure which one makes more sense - `fltk` & `fltk-full` or `fltk-minimal` and `fltk` - but I think having a *light* derivation for the Fast *Light* ToolKit prolly makes sense. :smile:
