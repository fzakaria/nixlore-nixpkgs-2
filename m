From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs28Packages.pdf-tools fails to build
Date: Sun, 15 May 2022 06:39:54 +0000
Message-ID: <172178.c1126871644@nixpkgs.nixlore.dev>
In-Reply-To: <172178@nixpkgs.nixlore.dev>
References: <172178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172178#issuecomment-1126871644
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since above PR is merged and pdf-tools builds on current HEAD, I will close this.
```
[alice@applePrincess:~/work/nixpkgs]$ git show HEAD 
commit d0b82caceea797bc27db6121dae0208e6b19b313 (HEAD -> master, upstream/master)
Merge: 09692a459cf b2f44c3e6e6
Author: Jörg Thalheim <Mic92@users.noreply.github.com>
Date:   Sun May 15 07:08:53 2022 +0100

    Merge pull request #173067 from andersk/mozillavpn-debug
    
    mozillavpn: Disable debug mode


[alice@applePrincess:~/work/nixpkgs]$ nix build '.#emacs28Packages.pdf-tools'

[alice@applePrincess:~/work/nixpkgs]$ ./result
result/     result-dev/ 

[alice@applePrincess:~/work/nixpkgs]$ ls ./result
nix-support  share

[alice@applePrincess:~/work/nixpkgs]$ ls ./result/share/emacs/site-lisp/elpa/pdf-tools-20220512.145/
epdfinfo       pdf-cache.el   pdf-dev.elc      pdf-info.el     pdf-isearch.elc  pdf-loader.el   pdf-macs.elc  pdf-occur.el    pdf-outline.elc  pdf-tools-autoloads.el  pdf-tools-pkg.el  pdf-view.el     pdf-virtual.elc
pdf-annot.el   pdf-cache.elc  pdf-history.el   pdf-info.elc    pdf-links.el     pdf-loader.elc  pdf-misc.el   pdf-occur.elc   pdf-sync.el      pdf-tools.el            pdf-util.el       pdf-view.elc
pdf-annot.elc  pdf-dev.el     pdf-history.elc  pdf-isearch.el  pdf-links.elc    pdf-macs.el     pdf-misc.elc  pdf-outline.el  pdf-sync.elc     pdf-tools.elc           pdf-util.elc      pdf-virtual.el

[alice@applePrincess:~/work/nixpkgs]$ nix log ./result/
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/g06wf9z0jisqwy9vgwnginmd85w09flz-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Using Emacs 28.1
cd server && ./autogen.sh
Running autoreconf...
configure.ac:15: installing './ar-lib'
configure.ac:11: installing './compile'
configure.ac:78: installing './config.guess'
configure.ac:78: installing './config.sub'
configure.ac:6: installing './install-sh'
configure.ac:6: installing './missing'
Makefile.am: installing './depcomp'
cd server && ./configure -q

Is case-sensitive searching enabled ?     yes
Is modifying text annotations enabled ?   yes
Is modifying markup annotations enabled ? yes

make -C server
make[1]: Entering directory '/build/source/server'
make  all-am
make[2]: Entering directory '/build/source/server'
gcc -DHAVE_CONFIG_H -I.    -Wall -I/nix/store/s5p6q1gmdxcln7014rwd6cbn8b9lqn46-glib-2.72.1-dev/include/glib-2.0 -I/nix/store/bkrlv1ds0sak1jdcrfhllsfr0y9paqi6-glib-2.72.1/lib/glib-2.0/include -I/nix/store/53rh1bq8cny2m13zicwa33k3irh2c6rx->
epdfinfo.c: In function 'annotation_markup_append_text_region':
epdfinfo.c:1383:5: warning: 'poppler_page_get_selection_region' is deprecated: Use poppler_page_get_selected_region instead [-Wdeprecated-declarations]
 1383 |     poppler_page_get_selection_region (page, 1.0, POPPLER_SELECTION_GLYPH, region);
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/53rh1bq8cny2m13zicwa33k3irh2c6rx-poppler-glib-22.04.0-dev/include/poppler/glib/poppler.h:247,
                 from epdfinfo.c:28:
/nix/store/53rh1bq8cny2m13zicwa33k3irh2c6rx-poppler-glib-22.04.0-dev/include/poppler/glib/poppler-page.h:75:8: note: declared here
   75 | GList *poppler_page_get_selection_region(PopplerPage *page, gdouble scale, PopplerSelectionStyle style, PopplerRectangle *selection) G_GNUC_DEPRECATED_FOR(poppler_page_get_selected_region);
      |        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
mv -f .deps/epdfinfo-epdfinfo.Tpo .deps/epdfinfo-epdfinfo.Po
g++ -DHAVE_CONFIG_H -I.    -Wall -Wall -I/nix/store/s5p6q1gmdxcln7014rwd6cbn8b9lqn46-glib-2.72.1-dev/include/glib-2.0 -I/nix/store/bkrlv1ds0sak1jdcrfhllsfr0y9paqi6-glib-2.72.1/lib/glib-2.0/include -I/nix/store/53rh1bq8cny2m13zicwa33k3irh>
mv -f .deps/epdfinfo-poppler-hack.Tpo .deps/epdfinfo-poppler-hack.Po
gcc -DHAVE_CONFIG_H -I.    -w -I/nix/store/sm20x1x5mly3r9adv751ipczbq8p66a5-zlib-1.2.12-dev/include -DSYNCTEX_USE_LOCAL_HEADER -g -O2 -MT libsynctex_a-synctex_parser.o -MD -MP -MF .deps/libsynctex_a-synctex_parser.Tpo -c -o libsynctex_a->
mv -f .deps/libsynctex_a-synctex_parser.Tpo .deps/libsynctex_a-synctex_parser.Po
gcc -DHAVE_CONFIG_H -I.    -w -I/nix/store/sm20x1x5mly3r9adv751ipczbq8p66a5-zlib-1.2.12-dev/include -DSYNCTEX_USE_LOCAL_HEADER -g -O2 -MT libsynctex_a-synctex_parser_utils.o -MD -MP -MF .deps/libsynctex_a-synctex_parser_utils.Tpo -c -o l>
mv -f .deps/libsynctex_a-synctex_parser_utils.Tpo .deps/libsynctex_a-synctex_parser_utils.Po
rm -f libsynctex.a
ar cru libsynctex.a libsynctex_a-synctex_parser.o libsynctex_a-synctex_parser_utils.o 
ar: `u' modifier ignored since `D' is the default (see `U')
ranlib libsynctex.a
g++ -Wall -Wall -I/nix/store/s5p6q1gmdxcln7014rwd6cbn8b9lqn46-glib-2.72.1-dev/include/glib-2.0 -I/nix/store/bkrlv1ds0sak1jdcrfhllsfr0y9paqi6-glib-2.72.1/lib/glib-2.0/include -I/nix/store/53rh1bq8cny2m13zicwa33k3irh2c6rx-poppler-glib-22.0>
/nix/store/rs684lgm8k7akkgbisb49z4vpxxc2zns-binutils-2.38/bin/ld: epdfinfo-epdfinfo.o: in function `mktempfile':
/build/source/server/epdfinfo.c:354: warning: the use of `tempnam' is dangerous, better use `mkstemp'
make[2]: Leaving directory '/build/source/server'
make[1]: Leaving directory '/build/source/server'
package-build/package-recipe-mode.el: Warning: Use keywords rather than deprecated positional arguments to `define-minor-mode'
Copying files (->) and directories (=>)
  from /build/working/pdf-tools/
  to /build/pdf-toolsvWpAFQ/pdf-tools-20220512.145
  ! lisp/pdf-annot.el -> pdf-annot.el

```
