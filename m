From: "hannesweisbach" <hannesweisbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: use the same wxGTK version for KiCad and for wxPython
Date: Mon, 05 Oct 2020 13:46:38 +0000
Message-ID: <98634.c703643280@nixpkgs.nixlore.dev>
In-Reply-To: <98634@nixpkgs.nixlore.dev>
References: <98634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98634#issuecomment-703643280
X-GitHub-Login: hannesweisbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> my current assumption is that a runtime mismatch of wxPython and wxWidgets only breaks the GUI elements of scripting support
> with the admitted bias that that is the only failure i know how to detect

Oh, ok. I took failure to open the scripting console in the GUI as "scripting doesnt work". I don't know a way to test scripting either.

> > It seems to me wxPython is more picky about the wxWidgets version it gets compiled with/against, than KiCad
> 
> which is why passing a quasi random wxWidgets to wxPython seems like a good way to break wxPython, and kicad along with it

To me too, which is why I am not doing that, but building KiCad with the wxwidgets version of wxPython, if scripting support is enabled.

Maybe scripting should be default on, but **GUI scripting** should be default off, i.e the follwing CMake variables of KiCad default to OFF:
```
KICAD_SCRIPTING_WXPYTHON
KICAD_SCRIPTING_WXPYTHON_PHOENIX
```

and maybe 

```
KICAD_SCRIPTING_ACTION_MENU
```
?

That would corresponding to Nix' philosophy of building to most comprehensive version of the package (i.e. scripting enabled) and keep the number of options down. At the same time it would disable (by default) potentially not compiling/not working functionality (GUI scripting). What do you think?

> 
> but between kicad, kicad-unstable and getting either to work on darwin, and wxPython's continuing use of non-release wxWidgets
> it seems to me that carefully composing wxPython in the kicad package is indeed a fair way forward
>

Why? wxPython should specify with which wxWidgets it wants to be compiled. That has nothing to do with KiCad. I'm just using the same (version of) wxwidgets for KiCad …

If we enabled general scripting by default and introduced an option for GUI-scripting we could for now avoid the issues with wxPython.

> unless someone can figure out how to resolve these things in the wxPython package, then maybe you can pass wxGTK31 into wxPython, and use wxPython.wxwidgets

Tested it and it won't compile. I didn't dig deeper into why, because it's my understanding that neither is supported by KiCad nor by wxPython (at least on macOS).
wxPython 4.1 didn't compile either (iirc).
That's the point where I basically gave up doing things on my own decided that the path of least resistnace is following the "official" builder of KiCad on macOS (https://gitlab.com/kicad/packaging/kicad-mac-builder/-/tree/master/kicad-mac-builder).
