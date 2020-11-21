From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] qt515.qtwebkit: unbreak
Date: Sat, 21 Nov 2020 08:57:27 +0000
Message-ID: <104474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104474
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

More qt515 fixes (like https://github.com/NixOS/nixpkgs/pull/102840) with unbroken qt515.qtwebkit.

Here's a `git grep` list of packages that use qt514 in `all-packages.nix`. Ideally each of them needs to have at least a comment explaining why it uses qt514 and not qt515. Usually they are pinned to qt514 since qt515.qtwebkit is broken on master, but not on this branch - hence every package listed here likely _can_ use qt515.

- [x] digitalbitbox - has a comment regarding qt514 (segfaults with qt515).
- [ ] apitrace
- [ ] brewtarget (@mmahut)
- [ ] calamares (@manveru)
- [ ] clementine - has a comment regarding qt514 (for the next update)
- [ ] mellowplayer (@kalbasit)
- [ ] dsview (@bachp)
- [ ] fontmatrix
- [x] hal-hardware-analyzer (@risicle)
- [x] heaptrack (@gebner) - already fixed in #104442
- [ ] i-score (@magnetophon)
- [ ] iannix (@freezeboy)
- [ ] partition-manager (@peterhoeg)
- [ ] ksmoothdock (@SCOTT-HAMILTON)
- [ ] kstars (@TimPut)
- [ ] nixnote2 (@htr)
- [ ] nmapsi4 (@peterhoeg)
- [ ] olive-editor (@balsoft)
- [ ] owncloud-client (@qknight)
- [ ] qownnotes (@dtzWill)
- [x] qtikz
- [ ] rosegarden (@lebastr)
- [ ] subsurface (@mguentner)
- [ ] teamviewer (@jagajaga)
- [x] texworks (@dotlambda)
- [ ] wkhtmltopdf (@jb55)
- [ ] colmap (@lebastr)
- [ ] nextpnr (@thoughtpolice @emilazy)
- [ ] supercollider (@MrMebelMan)
- [ ] phantomjs2 (@aflatter)
- [ ] qtcreator (@akaWolf)
- [ ] herqq
- [ ] qolibri
- [ ] qgnomeplatform - should be handled in https://github.com/NixOS/nixpkgs/pull/102594 .
- [ ] vtk_9 (@tfmoraes)
- [ ] qmc2
- [ ] zeal (@svenkeidel @peterhoeg)
- [ ] antimony (@rnhmjoj)
- [ ] in
- [ ] bibletime
- [ ] calligra (@phreedom @ebzzry @zraexy)
- [ ] cb2bib (@edwtjo)
- [ ] copyq (@willtim)
- [ ] dfilemanager
- [ ] drawpile (@fgaz)
- [ ] drawpile-server-headless
- [ ] evilpixie (@fgaz)
- [x] ghostwriter (@dotlambda)
- [x] goldendict (@gebner @astsmtl @sikmir) - fixed in #106774
- [x] gqrx - should be handled in https://github.com/NixOS/nixpkgs/pull/99685 .
- [ ] mindforger
- [ ] multibootusb
- [x] gpsbabel (@rycee)
- [x] gpsbabel-gui (@sikmir)
- [x] inspectrum - should be handled in https://github.com/NixOS/nixpkgs/pull/99685 .
- [ ] ipe (@ttuegel)
- [ ] kdevelop-pg-qt
- [ ] kdevelop-unwrapped (@ambrop72)
- [ ] kdev-php (@aanderse)
- [ ] kdev-python
- [ ] kexi (@zraexy)
- [ ] kotatogram-desktop (@ilya-fedin)
- [ ] krusader (@sander @turion)
- [ ] kvirc (@suhr)
- [ ] librecad (@kiwi @viric)
- [ ] libreoffice (@7c6f434c)
- [ ] lsd2dsl (@sikmir)
- [x] mapmap (@erictapen)
- [ ] mendeley (@dtzWill)
- [ ] merkaartor
- [ ] p4v (@nathyong @nioncode)
- [ ] polyphone (@Maxdamantus)
- [ ] shotcut (@cillianderoiste @woffs @peti)
- [ ] smtube (@vbgl)
- [ ] mythtv (@titanous)
- [ ] notepadqq (@rszibele)
- [ ] obs-ndi (@peti @jshcmbll)
- [ ] pulseview (@bjornfor)
- [ ] in
- [ ] qlandkartegt (@sikmir)
- [x] qmapshack (@dotlambda @sikmir)
- [x] qsyncthingtray
- [ ] quiterss (@primeos)
- [ ] falkon (@peterhoeg)
- [ ] rapcad (@7c6f434c)
- [x] rclone-browser (@dotlambda)
- [ ] rpcs3 (@abbradar @nocent)
- [ ] rstudio (@ehmry @changlinli @ciil)
- [ ] sayonara (@deepfire)
- [ ] scantailor-advanced (@jfrankenau)
- [x] scribusUnstable (@erictapen @kiwi)
- [x] seafile-client
- [ ] swift-im (@orivej)
- [ ] toggldesktop (@yegortimoshenko)
- [ ] tony (@orivej)
- [ ] trojita (@ehmry)
- [ ] valentina (@jfrankenau)
- [ ] qpdfview (@7c6f434c)
- [ ] virtualbox (@svanderburg)
- [x] vlc
- [ ] wpsoffice (@Ninlives @Th0rgal)
- [ ] xygrib (@SuperSandro2000 @johannesloetzsch)
- [ ] zanshin (@zraexy)
- [ ] zombietrackergps (@Sohalt)
- [ ] bitcoin-unlimited (@DmitryTsygankov)
- [ ] bitcoin-classic (@jefdaj)
- [ ] bitcoin-gold (@mmahut)
- [ ] digibyte (@mmahut)
- [ ] litecoin (@offlinehacker)
- [ ] vertcoin (@mmahut)
- [x] digikam
- [ ] hedgewars (@kragniz @fpletz)
- [ ] solarus
- [ ] solarus-quest-editor
- [ ] apmplanner2 (@wucke13)
- [ ] mame (@gnidorah)
- [ ] wacomtablet (@Thra11)
- [ ] golden-cheetah (@ocharles)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix-useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104474
base-commit: 39acab635852079f9a144de0e0f3f6cf9e6a5f1d
