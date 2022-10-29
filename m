From: "Smona" <Smona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yarn2nix: Handle lockfile entries with multiple integrity hashes
Date: Sat, 29 Oct 2022 00:22:10 +0000
Message-ID: <197185.c1295658925@nixpkgs.nixlore.dev>
In-Reply-To: <197185@nixpkgs.nixlore.dev>
References: <197185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197185#issuecomment-1295658925
X-GitHub-Login: Smona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently running `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`

Rebuilt 85 packages:

apache-airflow CharacterCompressor CompBus constant-detune-chorus discourse discourse element-desktop element-desktop element-web emscripten emscripten-json-c emscripten-libxml2 emscripten-xmlmirror-unstable emscripten-zlib faust faust2alqt faust2alsa faust2csound faust2firefox faust2jack faust2jackrust faust2jaqt faust2ladspa faust2lv2 faustCompressors faustlive faustPhhysicalModeling faustPhysicalModeling fixup_yarn_lock gitlab gitlab-ee gotify-server guitarix HedgeDoc HedgeDoc heroic heroic kapitonov-plugins-pack LazyLimiter lemmy-ui listmonk mastodon matrix-alertmanager matrix-appservice-discord matrix-appservice-slack MBdistortion mephisto meshcentral micropad mirakurun mooSpace-unstable oni2 outline peertube pgadmin pgadmin plausible pluginUtils pomerium powerdns-admin puppeteer-cli python3.10-apache-airflow python3.10-tandoor-recipes python3.9-apache-airflow ratman renderer RhythmDelay rmfakecloud RStudio RStudio RStudio RStudio schildichat-desktop schildichat-desktop schildichat-web Sharedown shelfMultiBand synapse-admin Tambura uivonim-unstable vieb VoiceOfFaust woodpecker-server yarn2nix zammad

All builds succeeded, except for some packages which are already broken for unrelated reasons. There is one package, `oni2` which seemingly fails to build due to this change. I'll add a commit which updates its dependency sha.
```
error: builder for '/nix/store/q1yxsyaxx0xc8a35p3k8rkpb4yqz1zhv-constant-detune-chorus-0.1.3.drv' failed with exit code 1;
       last 10 log lines:
       >   start compileMultiSignal
       >
       >              start prepare
       >
       >                         start deBruijn2Sym
       >
       >                    end deBruijn2Sym (duration : 0.00380588)
       >
       >                      start L1 typeAnnotation
       > ERROR3 : n is NaN in an Interval
       For full logs, run 'nix log /nix/store/q1yxsyaxx0xc8a35p3k8rkpb4yqz1zhv-constant-detune-chorus-0.1.3.drv'.
error: builder for '/nix/store/hkjkfww1wj89bc8f82s92hlp3yhxvnd3-emscripten-libxml2-2.10.2.drv' failed with exit code 1;
       last 10 log lines:
       > ++ _callImplicitHook 0 failureHook
       > ++ local def=0
       > ++ local hookName=failureHook
       > ++ declare -F failureHook
       > ++ type -p failureHook
       > ++ '[' -n '' ']'
       > ++ return 0
       > + return 0
       > + '[' -n '' ']'
       > + return 1
       For full logs, run 'nix log /nix/store/hkjkfww1wj89bc8f82s92hlp3yhxvnd3-emscripten-libxml2-2.10.2.drv'.
error: 1 dependencies of derivation '/nix/store/x37gpd4lww2y3y2jinm7j45r0i9airz5-emscripten-xmlmirror-unstable-2016-06-05.drv' failed to build
error: builder for '/nix/store/jx96fz0vhdk41ppnplzfijjwnw3rn1ij-faustPhhysicalModeling-2.20.2.drv' failed with exit code 2;
       last 10 log lines:
       >          end prepare2 (duration : 4.19617e-05)
       >
       >         end compileMultiSignal (duration : 0.035872)
       >
       > end generateCode (duration : 0.0493979)
       > bass.cpp:13673:10: fatal error: bass.h: No such file or directory
       > 13673 | #include <bass.h>
       >       |          ^~~~~~~~
       > compilation terminated.
       > make: *** [Makefile:223: bass.o] Error 1
       For full logs, run 'nix log /nix/store/jx96fz0vhdk41ppnplzfijjwnw3rn1ij-faustPhhysicalModeling-2.20.2.drv'.
error: builder for '/nix/store/cydmxgjx4chr1bdp44kidl4jmcnwy28s-mirakurun-3.8.0.drv' failed with exit code 1;
       last 10 log lines:
       > patching file src/Mirakurun/config.ts
       > Hunk #1 succeeded at 150 (offset 4 lines).
       > Hunk #2 succeeded at 308 (offset 7 lines).
       > Hunk #3 succeeded at 351 (offset 7 lines).
       > configuring
       > building
       > yarn run v1.22.19
       > error mirakurun@3.8.0: The engine "node" is incompatible with this module. Expected version "^12 || ^14 || ^16". Got "18.10.0"
       > error Commands cannot run with an incompatible environment.
       > info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
       For full logs, run 'nix log /nix/store/cydmxgjx4chr1bdp44kidl4jmcnwy28s-mirakurun-3.8.0.drv'.
error: 1 dependencies of derivation '/nix/store/mjll2zgl02m9vba1bhz0vbngyjzpxz0z-mirakurun-3.8.0.drv' failed to build
warning: dumping very large path (> 256 MiB); this may run out of memory
error: hash mismatch in fixed-output derivation '/nix/store/2qjj6mcwdv00xp86jgp559li3wpv2mc9-oni2-fetch-deps.drv':
         specified: sha256-k7G6jPJfxCCSuSucPfiXljCVJhmjl/BxWMCEjv2tfhA=
            got:    sha256-jtPRgAFyoy2ILPQyHVVIzX2DZj30K6xnJei1P4SMtBc=
error: 1 dependencies of derivation '/nix/store/ibrxqpvza7bj5dbnb5z3wkd81hf4hh4m-oni2-0.5.7.drv' failed to build
```
