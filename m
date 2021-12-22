From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fltk*: Bump
Date: Wed, 22 Dec 2021 18:13:18 +0000
Message-ID: <151782.c999772449@nixpkgs.nixlore.dev>
In-Reply-To: <151782@nixpkgs.nixlore.dev>
References: <151782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151782#issuecomment-999772449
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a first nixpkgs-review run, without testing any of the binaries:

Result of `nixpkgs-review pr 151782` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- octave-jit
- octavePackages.fem-fenics
- octavePackages.vibes
- octavePackages.vrml

  1 package failed to build:

- fldigi

  138 packages built:

- afterstep
- alsa-tools
- bumblebee
- crowbar
- csound
- csound-qt
- cubicsdr
- dillo
- dump1090
- ensemble-chorus
- eureka-editor
- exrdisplay
- faust2csound
- flightgear
- fllog
- flmsg
- flpsed
- flrig
- fltk
- fltk-minimal
- fltk14
- fltk14-minimal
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
- gqrx-gr-audio
- gqrx-portaudio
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
- openwebrx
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

---

`fldigi` complains during configure:
> ```
> checking for fltk-config... /nix/store/ylfmx4b1hw2q3xmfh7m3qiicrhszp04g-fltk-1.4.x-2021-12-21/bin/fltk-config
> configure: WARNING: fldigi may not work with FLTK 1.4.0
> ```
And the build error:
> ```
>   CXXLD    fldigi
> /nix/store/lbxfixyw1yk099pjyaiy3xj5dl7kxm1g-binutils-2.35.2/bin/ld: /nix/store/ylfmx4b1hw2q3xmfh7m3qiicrhszp04g-fltk-1.4.x-2021-12-21/lib/libfltk.so: undefined reference to `Fl::cairo_make_current(Fl_Window*)'
> collect2: error: ld returned 1 exit status
> ```
Will look into it.
