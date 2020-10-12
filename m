From: "hannesweisbach" <hannesweisbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: use the same wxGTK version for KiCad and for wxPython
Date: Mon, 12 Oct 2020 10:22:05 +0000
Message-ID: <98634.c707031205@nixpkgs.nixlore.dev>
In-Reply-To: <98634@nixpkgs.nixlore.dev>
References: <98634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98634#issuecomment-707031205
X-GitHub-Login: hannesweisbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why? wxPython should specify with which wxWidgets it wants to be compiled. That has nothing to do with KiCad. I'm just using the same (version of) wxwidgets for KiCad …
> 
> sorry, i hadn't seen the latest change and assumed you were still passing wxWidgets into wxPython

Lol, ok. I was totally confused ;)


> 
> does this not lose the ability to use #98538?

Well, no. These are orthogonal, imo.

First, using the same wxwidgets for wxPython and KiCad is mandatory if you want the scripting console in pcbnew. (As a sidenote: it is my understanding now, that scripting may very well work, even if the scipting console in pcbnew does not. It is my understand that, if `import pcbnew` works in python, then the scripting should work. Any other tests should really be part of pcbnew/KiCad.)

Second, #98538 is used to build wxPython on macOS (since it is on macOS KiCad is really picky, at least right now). Hopefully that changes in the future, but right now that is what we have to work with :(

I imagine something like: `wxPython-kicad = wxPython.override{wxGTK = wxGTK30-gtk3-kicad }` either als standalone package (unlikely) or inside KiCad (kicad/default.nix):

instead of (currently) doing:
```
 wxPython = python.pkgs.wxPython_4_0;
```

I imagine something like:

```
 wxPython = if stdenv.isDarwin
  python.pkgs.wxPython_4_0.override{ wxGTK = wxGTK30-gtk3-kicad; }
else
  python.pkgs.wxPython_4_0;
```

Thus getting the desired behaviour on macOS while preserving the status quo on all other OSs.

Well, at least that's how it will work in my mind ;)

Still waiting on #96267, #98379 and #98565. It seems to me no package except KiCad builds app bundles for macOS on Nix ;)
