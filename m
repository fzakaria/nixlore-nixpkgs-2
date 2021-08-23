From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ricochet-refresh: init at 3.0.10
Date: Mon, 23 Aug 2021 06:52:39 +0000
Message-ID: <128440.c903491817@nixpkgs.nixlore.dev>
In-Reply-To: <128440@nixpkgs.nixlore.dev>
References: <128440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128440#issuecomment-903491817
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 4 hidden conversations

let me resurrect this review thread
> pkgs/applications/networking/instant-messengers/ricochet-refresh/default.nix
> ```
>   dontStrip = true;
> 
>   src = fetchurl {
>     url = "https://github.com/blueprint-freespeech/ricochet-refresh/releases/download/v${version}-release/ricochet-refresh-${version}-linux-x86_64.tar.gz";
> ```
>
> @SuperSandro2000 on Jun 30 Member
> Can we use the github tarball instead?

> @pospeselr pospeselr on Jul 11 Author
> No, this is a binary release

> @SuperSandro2000 SuperSandro2000 on Jul 11 Member
> Is there a reason why we are not building from source here?

> @pospeselr pospeselr on Jul 23 Author
> The build system/scripts aren't exactly stable, binary release makes it easier for us to maintain.

> binary release makes it easier for us to maintain

binary release makes it easier to include spyware ...

> The build system/scripts aren't exactly stable

then lets fix the build system : )

this works for me:

https://github.com/milahu/nur-packages/blob/master/pkgs/ricochet-refresh/default.nix

([NUR](https://nur.nix-community.org/) is much faster for publishing new packages)

done: clone submodules
> WARNING: Failure to find: /build/source/src/libtego/../extern/fmt/src/format.cc
> make[2]: *** No rule to make target '/build/source/src/libtego/../extern/fmt/src/format.cc', needed by '../build/release/libtego/.obj/format.o'.  Stop.

looks like the git submodule `ricochet-refresh/src/extern/fmt` is not cloned
https://github.com/blueprint-freespeech/ricochet-refresh/tree/main/src/extern

edit: that was a caching issue. i changed the sha256 of ricochet, and now submodules work.

done: update commit of git submodule
> Submodule 'src/extern/tor' (https://git.torproject.org/tor.git) registered for path 'src/extern/tor'
> Initialized empty Git repository in /nix/store/8p9c3sbsgklp770njzw7nlsr7l6bs0k6-source/src/extern/tor/.git/
> fatal: invalid refspec '+refs/tags/tor-0.4.6.5^{}'
> **error: Server does not allow request for unadvertised object 62a500dd1d3ad012e12b7bf49fad912c9733107a**

the "invalid refspec" is not fatal, but the missing commit 62a500d is fatal.
after fixing the commit, git still says "invalid refspec", but now its working

edit: the second message (Server does not allow request) is also just a warning.
fetchgit should do a full-clone and checkout the commit (yes, the commit exists)

done: build translations
> make[2]: *** No rule to make target '/build/source/src/tego_ui/translation/ricochet_ru.qm', needed by '/build/source/build/release/tego_ui/.rcc/qrc_embedded.cpp'.  Stop.

[ricochet-refresh/src/tego_ui/translation/ricochet_ru.ts](https://github.com/blueprint-freespeech/ricochet-refresh/blob/main/src/tego_ui/translation/ricochet_ru.ts) should be converted to `ricochet_ru.qm`
in `ricochet-refresh/src/tego_ui/tego_ui.pro`
```qmake
# Only build translations when creating the primary makefile.
{
    contains(QMAKE_HOST.os,Windows):QMAKE_LRELEASE = $$[QT_INSTALL_BINS]/lrelease.exe
    else:QMAKE_LRELEASE = $$[QT_INSTALL_BINS]/lrelease
    for (translation, TRANSLATIONS) {
        system($$QMAKE_LRELEASE translation/$${translation}.ts -qm translation/$${translation}.qm)
    }
}
```
-> maybe add `src/tego_ui/tego_ui.pro` to `qmakeFlags`

> else:QMAKE_LRELEASE = $$[QT_INSTALL_BINS]/lrelease

will set QMAKE_LRELEASE to `/nix/store/c1nv9194gf8vlhaccm981qdb9877pmlb-qtbase-5.15.2-dev/bin/lrelease` -> No such file

done: mkdir build && cd build && qmake ../src
```
mkdir build
cd build

qmake ../src
```
done: ld: undefined reference to tego_error_get_message
see https://github.com/blueprint-freespeech/ricochet-refresh/issues/104

solved by removing the `-flto` flag in `src/qmake_includes/*_flags.pri`,
and adding `CONFIG+=ltcg` to `qmakeFlags`

related:
https://github.com/blueprint-freespeech/ricochet-refresh/issues/104
https://github.com/blueprint-freespeech/ricochet-refresh/issues/110
