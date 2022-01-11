From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glew: switch to use cmake
Date: Tue, 11 Jan 2022 15:45:18 +0000
Message-ID: <153548.c1010091539@nixpkgs.nixlore.dev>
In-Reply-To: <153548@nixpkgs.nixlore.dev>
References: <153548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153548#issuecomment-1010091539
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see any more regressions on non-nixos
<detail>
```
nix build -f build.nix --option keep-going true
error: builder for '/nix/store/ff7vcnz8dgjy604a7r7b36bvrp3az9rn-anura-engine-unstable-2021-11-23.drv' failed with exit code 2;
       last 10 log lines:
       > Building: src/speech_dialog.cpp
       > Building: src/stats.cpp
       > Building: src/stats_server.cpp
       > Building: src/stats_server_main.cpp
       > src/sound.cpp: In member function 'virtual void sound::{anonymous}::BinauralDelaySoundEffectFilter::MixData(float*, int)':
       > src/sound.cpp:1232:40: error: expected primary-expression before 'int'
       >  1232 |             const int nsamples_delay = int(std::abs<float>(delay_)*SampleRate);
       >       |                                        ^~~
       > make: *** [Makefile:235: build/sound.o] Error 1
       > make: *** Waiting for unfinished jobs....
       For full logs, run 'nix log /nix/store/ff7vcnz8dgjy604a7r7b36bvrp3az9rn-anura-engine-unstable-2021-11-23.drv'.
error: 1 dependencies of derivation '/nix/store/bawnl1sha1izdnvbq6r7dj7r3mr7dmzy-frogatto-unstable-2020-12-04.drv' failed to build
error: builder for '/nix/store/fz0v5w9y6m6r7v470jjbknm9zlvxzj8i-bumblebee-3.2.1.tar.gz.drv' failed with exit code 1;
       last 6 log lines:
       >
       > trying https://bumblebee-project.org/bumblebee-3.2.1.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (7) Couldn't connect to server
       > error: cannot download bumblebee-3.2.1.tar.gz from any mirror
       For full logs, run 'nix log /nix/store/fz0v5w9y6m6r7v470jjbknm9zlvxzj8i-bumblebee-3.2.1.tar.gz.drv'.
error: builder for '/nix/store/nsc1132qlh138cp24yndj7dymks32qk0-fltk-1.3.8.drv' failed with exit code 2;
       last 10 log lines:
       > /build/source/src/Fl_Sys_Menu_Bar.mm:481: warning: documented symbol 'Fl_Sys_Menu_Bar::Fl_Sys_Menu_Bar' was not declared or defined.
       > /build/source/src/Fl_Sys_Menu_Bar.mm:491: warning: documented symbol 'Fl_Sys_Menu_Bar::~Fl_Sys_Menu_Bar' was not declared or defined.
       > /build/source/src/Fl_Sys_Menu_Bar.mm:516: warning: documented symbol 'void Fl_Mac_App_Menu::custom_application_menu_items' was not declared or defined.
       > Built target pdf
       > Generating HTML documentation
       > error: Could not create output directory /build/source/build/documentation/html
       > make[3]: *** [documentation/CMakeFiles/html.dir/build.make:71: documentation/CMakeFiles/html] Error 1
       > make[2]: *** [CMakeFiles/Makefile2:437: documentation/CMakeFiles/html.dir/all] Error 2
       > make[1]: *** [CMakeFiles/Makefile2:497: documentation/CMakeFiles/docs.dir/rule] Error 2
       > make: *** [Makefile:208: docs] Error 2
       For full logs, run 'nix log /nix/store/nsc1132qlh138cp24yndj7dymks32qk0-fltk-1.3.8.drv'.
error: 1 dependencies of derivation '/nix/store/1hzd066pzs6n339b68arifiby12gzhgg-virtualgl-lib-2.6.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/75kjkx51kfirbrzg2w11xy1qbc93sn42-virtualgl-2.6.5.drv' failed to build
error: 2 dependencies of derivation '/nix/store/0zrgyd5in51irvisramj9rmizva63082-bumblebee-3.2.1.drv' failed to build
error: builder for '/nix/store/izrrw29n776l7jsnppbmnbrbgm7ylfnw-opendungeons-unstable-2021-11-06.drv' failed with exit code 2;
       last 10 log lines:
       > [ 98%] Building CXX object CMakeFiles/opendungeons.dir/source/utils/VectorInt64.cpp.o
       > [ 98%] Building CXX object CMakeFiles/opendungeons.dir/source/ODApplication.cpp.o
       > [ 99%] Building CXX object CMakeFiles/opendungeons.dir/source/main.cpp.o
       > [ 99%] Building CXX object CMakeFiles/opendungeons.dir/source/utils/StackTraceUnix.cpp.o
       > [100%] Linking CXX executable opendungeons
       > /nix/store/cdm6zywd51mbabxhklsixwcskv4n70s3-binutils-2.35.2/bin/ld: cannot find -lBoost::date_time
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [CMakeFiles/opendungeons.dir/build.make:3812: opendungeons] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:83: CMakeFiles/opendungeons.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/izrrw29n776l7jsnppbmnbrbgm7ylfnw-opendungeons-unstable-2021-11-06.drv'.
error: 4 dependencies of derivation '/nix/store/9sxh3vbc73mxgf76iailfdb6kd8ma1mh-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qy48lq1jdvfgq82drhdfh52xsl2c97cx-review-shell.drv' failed to build
```
</detail>

Let's build fltk to ensure this is not going to break on Hydra:
@GrahamcOfBorg build fltk
