From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave-kernel: 0.32.0 -> 0.34.2
Date: Sat, 16 Apr 2022 23:45:40 +0000
Message-ID: <164189.c1100771660@nixpkgs.nixlore.dev>
In-Reply-To: <164189@nixpkgs.nixlore.dev>
References: <164189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164189#issuecomment-1100771660
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not an error if you set your nix path appropriately :P

I suspect this PR is fine to merge, although I'm still seeing errors when I try to plot. I usually use this kernel in my own setup though, and I haven't had time to try it in my usual context yet. 

The errors I'm seeing are as follows:

```
> x = -10:0.1:10; plot (x, sin (x));
Inline plot failed, consider trying another graphics toolkit
error: print: rendering with fltk toolkit requires visible figure (DISPLAY=':1')
error: called from
    _make_figures>safe_print at line 125 column 7
    _make_figures at line 49 column 13
```

If I try to set a specific plot mode with `%plot png`, I get an aborted popup and 

```
error: graphics_toolkit: png toolkit is not available
error: called from
    graphics_toolkit at line 84 column 5

Insufficient GL support
error: unable to plot due to insufficient OpenGL support
Insufficient GL support
error: unable to plot due to insufficient OpenGL support
```

I suspect we just need to tweak the test derivation to enable the plotters. I tried doing it with `octaveFull` but plotting seems to crash the kernel in my initial attempts:

```
$(nix-build -E 'with import ./. {}; jupyter.override { definitions = { octave = (octave-kernel.override { octave = octaveFull; }).definition; }; }')/bin/jupyter-notebook
```
