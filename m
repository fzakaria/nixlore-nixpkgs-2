From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvmaf: 2.1.0 -> 2.1.1
Date: Thu, 21 Jan 2021 14:49:50 +0000
Message-ID: <110324.c764695489@nixpkgs.nixlore.dev>
In-Reply-To: <110324@nixpkgs.nixlore.dev>
References: <110324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110324#issuecomment-764695489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110324` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

5 packages marked as broken and skipped:

- libsForQt512.kdenlive
- libsForQt514.kdenlive
- python37Packages.rl-coach
- python38Packages.rl-coach
- python39Packages.baselines

  1 package failed to build and already failed to build on hydra master:

- soundkonverter: log was empty

  3 packages failed to build and are new build failures:

- (libsForQt5.soundkonverter): log was empty
- libsForQt512.soundkonverter: log was empty
- libsForQt514.soundkonverter: log was empty

30 packages built:

- MIDIVisualizer
- ffmpeg-full
- handbrake
- libsForQt5.kdenlive (libsForQt515.kdenlive ,plasma5Packages.kdenlive)
- libvmaf
- liquidsoap
- manim
- olive-editor
- printrun
- python37Packages.baselines
- python37Packages.gym
- python37Packages.moderngl-window
- python37Packages.pydub
- python37Packages.pyglet
- python37Packages.pytmx
- python37Packages.roboschool
- python38Packages.baselines
- python38Packages.gym
- python38Packages.moderngl-window
- python38Packages.pydub
- python38Packages.pyglet
- python38Packages.pytmx
- python38Packages.roboschool
- python39Packages.gym
- python39Packages.moderngl-window
- python39Packages.pydub
- python39Packages.pyglet
- python39Packages.pytmx
- python39Packages.roboschool
- webcamoid

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.gym:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'pyglet>=1.2.0,<=1.3.2' doesn't match anything in file 'setup.py'
substituteStream(): WARNING: pattern 'cloudpickle>=1.2.0,<1.4.0' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python38Packages.gym:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'pyglet>=1.2.0,<=1.3.2' doesn't match anything in file 'setup.py'
substituteStream(): WARNING: pattern 'cloudpickle>=1.2.0,<1.4.0' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python39Packages.gym:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'pyglet>=1.2.0,<=1.3.2' doesn't match anything in file 'setup.py'
substituteStream(): WARNING: pattern 'cloudpickle>=1.2.0,<1.4.0' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.
```
builder for '/nix/store/8mxsli029gwf1crhngc88zjhj7wb1jws-aacgain-1.9.0.drv' failed with exit code 2; last 10 log lines:                                                                       libutil/Utility.cpp:551:18: error: narrowing conversion of 'mp4v2::util::Utility::LC_HELP' from 'unsigned int' to 'int' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wnarrowing-Wnarrowing8;;]                                                                                                                                                                       551 |             case LC_HELP:                                                                                                                                                                 |                  ^~~~~~~                                                                                                                                                            libutil/Utility.cpp:555:18: error: narrowing conversion of 'mp4v2::util::Utility::LC_VERSION' from 'unsigned int' to 'int' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wnarrowing-Wnarrowing8;;]                                                                                                                                                                    555 |             case LC_VERSION:                                                                                                                                                              |                  ^~~~~~~~~~                                                                                                                                                         libutil/Utility.cpp:559:18: error: narrowing conversion of 'mp4v2::util::Utility::LC_VERSIONX' from 'unsigned int' to 'int' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wnarrowing-Wnarrowing8;;]                                                                                                                                                                   559 |             case LC_VERSIONX:                                                                                                                                                             |                  ^~~~~~~~~~~                                                                                                                                                        make: *** [GNUmakefile:1316: libutil/Utility.lo] Error 1                                                                                                                                  cannot build derivation '/nix/store/0f95kaya3znxyycljs6i22rsj7rgki00-soundkonverter.drv': 1 dependencies couldn't be built                                                                  cannot build derivation '/nix/store/0zy5ink6qqfj2sw3c5dymd3sls2dsdf7-soundkonverter.drv': 1 dependencies couldn't be built                                                                  cannot build derivation '/nix/store/nzihfq4zz1g9dqg1gsnhiyjm7jw39vbi-soundkonverter.drv': 1 dependencies couldn't be built                                                                  cannot build derivation '/nix/store/wqm1vrp8w5frqiywargvxrscd7skv1y0-env.drv': 3 dependencies couldn't be built 
```
