From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fltk1{3,4}: refactor
Date: Fri, 09 Jul 2021 10:25:19 +0000
Message-ID: <89929.c877082945@nixpkgs.nixlore.dev>
In-Reply-To: <89929@nixpkgs.nixlore.dev>
References: <89929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89929#issuecomment-877082945
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mmh, okay.

> the symlink /nix/store/b639g83rkzjs3hygjvg245s8d395nqaq-fltk-1.3.6/bin/fluid is broken, it points to /nix/store/b639g83rkzjs3hygjvg245s8d395nqaq-fltk-1.3.6/bin/../Applications/fluid.app/Contents/MacOS/fluid (which is missing)
> […]
> the symlink /nix/store/mc8vnrrnhfmj4q5gzvfixsq8vbslgfsk-fltk-1.3.6-bin/bin/CubeView is broken, it points to /nix/store/mc8vnrrnhfmj4q5gzvfixsq8vbslgfsk-fltk-1.3.6-bin/bin/../Applications/CubeView.app/Contents/MacOS/CubeView (which is missing)

I'll check what's going wrong there.

`TODO #3` seems easily `mv`able to `$out/Library/Frameworks/FLTK.framework`. Still unsure about the other two.

`afterstep` is broken when reviewing locally (even when building on master), but works fine on OfBorg. I *think* this is due to a `test -w /etc` check in the Makefile that fails on NixOS but returns success on my Ubuntu machine, prompting the fatal use of `ldconfig`? I'll see if forcing that test to fail makes a difference.

Regarding cairo on Darwin, I'll check if it works on 1.4 and consider writing upstream about it if they have a clue. I think the HTML docs were broken too?

---

Result of `nixpkgs-review pr 89929` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.osmosdr
- octave-jit
- octavePackages.fem-fenics
- octavePackages.vibes
- octavePackages.vrml

  1 package failed to build:

- afterstep

  133 packages built:

- alsa-tools
- bumblebee
- crowbar
- csound
- csound-qt
- cubicsdr
- dillo
- ensemble-chorus
- eureka-editor
- exrdisplay
- faust2csound
- fldigi
- fllog
- flmsg
- flpsed
- flrig
- fltk (fltk13)
- fltk-minimal
- fltk14
- fltrator
- flwrap
- gama
- giac-with-xcas
- giada
- gmsh
- gnss-sdr
- gnuradio3_8Packages.ais
- gnuradio3_8Packages.limesdr
- gnuradio3_8Packages.osmosdr
- gqrx
- hyper-haskell
- ja2-stracciatella
- jwm-settings-manager
- librsb
- limesuite
- liquidwar
- lmms
- minc_widgets
- mup
- new-session-manager
- octave
- octaveFull
- octavePackages.arduino
- octavePackages.audio
- octavePackages.bim
- octavePackages.bsltl
- octavePackages.cgi
- octavePackages.communications
- octavePackages.control
- octavePackages.data-smoothing
- octavePackages.database
- octavePackages.dataframe
- octavePackages.dicom
- octavePackages.divand
- octavePackages.doctest
- octavePackages.econometrics
- octavePackages.financial
- octavePackages.fits
- octavePackages.fpl
- octavePackages.fuzzy-logic-toolkit
- octavePackages.ga
- octavePackages.general
- octavePackages.generate_html
- octavePackages.geometry
- octavePackages.gsl
- octavePackages.image
- octavePackages.image-acquisition
- octavePackages.instrument-control
- octavePackages.interval
- octavePackages.io
- octavePackages.level-set
- octavePackages.linear-algebra
- octavePackages.lssa
- octavePackages.ltfat
- octavePackages.mapping
- octavePackages.matgeom
- octavePackages.miscellaneous
- octavePackages.msh
- octavePackages.mvn
- octavePackages.nan
- octavePackages.ncarray
- octavePackages.netcdf
- octavePackages.nurbs
- octavePackages.ocl
- octavePackages.octclip
- octavePackages.octproj
- octavePackages.optics
- octavePackages.optim
- octavePackages.optiminterp
- octavePackages.parallel
- octavePackages.quaternion
- octavePackages.queueing
- octavePackages.signal
- octavePackages.sockets
- octavePackages.sparsersb
- octavePackages.splines
- octavePackages.statistics
- octavePackages.stk
- octavePackages.strings
- octavePackages.struct
- octavePackages.symbolic
- octavePackages.tisean
- octavePackages.tsa
- octavePackages.video
- octavePackages.windows
- octavePackages.zeromq
- openems
- paulstretch
- posterazor
- pothos
- python38Packages.fipy
- python38Packages.python-csxcad
- python38Packages.python-openems
- python38Packages.soapysdr-with-plugins
- python39Packages.fipy
- python39Packages.python-csxcad
- python39Packages.python-openems
- python39Packages.soapysdr-with-plugins
- qradiolink
- rakarrack
- rtl_433
- sdrangel
- seaview
- soapysdr-with-plugins
- solfege
- tigervnc
- urh
- virtualgl
- virtualglLib
- welle-io
- xautoclick
- yoshimi
- zynaddsubfx-fltk
