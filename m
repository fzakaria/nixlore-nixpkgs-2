From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carlito: Use stdenv.mkDerivation
Date: Wed, 07 Dec 2022 03:48:58 +0000
Message-ID: <204734.c1340333903@nixpkgs.nixlore.dev>
In-Reply-To: <204734@nixpkgs.nixlore.dev>
References: <204734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204734#issuecomment-1340333903
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a clever trick, but optimisations must be correctness-preserving, and that `fetchzip` trick is not. We have massive silent breakage across the font packages as a result. I ran the following command:

```
export NIXPKS_for font in _3270font agave aileron alegreya alegreya-sans alice alkalami amiri andagii andika ankacoder ankacoder-condensed annapurna-sil anonymousPro arkpandora_ttf atkinson-hyperlegible aurulent-sans b612 babelstone-han baekmuk-ttf bakoma_ttf barlow behdad-fonts borg-sans-mono bront_fonts cabin caladea camingo-code cantarell-fonts cardo carlito cascadia-code ccsymbols charis-sil cherry chonburi-font clearlyU cm_unicode cnstrokeorder comfortaa comic-mono comic-neue comic-relief cooper-hewitt corefonts courier-prime cozette creep crimson crimson-pro culmus curie d2coding dancing-script dejavu_fonts dina-font dosemu_fonts dosis doulos-sil eb-garamond edukai eduli edusong edwin efont-unicode emacs-all-the-icons-fonts emojione encode-sans envypn-font etBook eunomia ezra-sil f5_6 fantasque-sans-mono ferrum fira fira-code fira-code-symbols fira-go fira-mono fixedsys-excelsior font-awesome_4 font-awesome_5 font-awesome_6 fraunces freefont_ttf galatia-sil gandom-fonts gelasio gentium gentium-book-basic glasstty-ttf go-font gohufont google-fonts gubbi-font gyre-fonts hack-font hackgen-font hackgen-nf-font hanazono hannom hasklig helvetica-neue-lt-std hermit hubot-sans hyperscrypt-font i-dot-ming ia-writer-duospace ibm-plex inconsolata inconsolata-lgc inriafonts inter iosevka iosevka-bin iosevka-comfy ipaexfont ipafont ir-standard-fonts iwona jetbrains-mono jost joypixels julia-mono junicode kacst kanit-font kanji-stroke-order-font kawkab-mono-font khmeros kochi-substitute kochi-substitute-naga10 kreative-square-fonts lalezar-fonts lao last-resort lato league-of-moveable-type lexend liberastika liberation-fonts liberation-sans-narrow libertine libertinus libre-baskerville libre-bodoni libre-caslon libre-franklin line-awesome linja-pi-pu-lukin lklug-sinhala lmmath lmodern lohit-fonts luculent lxgw-wenkai manrope maple-mono maple-mono-NF marathi-cursive martian-mono material-design-icons material-icons medio merriweather merriweather-sans meslo-lg meslo-lgs-nf migmix migu mno16 mona-sans monocraft monoid mononoki montserrat mph_2b_damase mplus-outline-fonts mro-unicode myrica nafees nahid-fonts nanum nanum-gothic-coding national-park-typeface navilu-font nerdfonts nika-fonts norwester-font noto-fonts ocr-a office-code-pro oldsindhi oldstandard open-dyslexic open-fonts open-sans openmoji-black openmoji-color orbitron overpass oxygenfonts parastoo-fonts paratype-pt-mono paratype-pt-sans paratype-pt-serif pecita penna poly powerline-fonts powerline-symbols pretendard profont proggyfonts public-sans quattrocento quattrocento-sans raleway recursive redhat-official-fonts rhodium-libre ricty rictydiminished-with-firacode roboto roboto-mono roboto-slab rounded-mgenplus route159 rubik ruwudu sahel-fonts samim-fonts sampradaya sarasa-gothic scheherazade scheherazade-new scientifica seshat shabnam-fonts shrikhand signwriting siji sil-abyssinica sil-padauk sitelen-seli-kiwen source-code-pro source-han-code-jp source-sans source-sans-pro source-serif source-serif-pro sourceHanPackages spleen stix-otf stix-two sudo-font tai-ahom takao tamsyn tamzen tempora_lgc tenderness terminus_font terminus_font_ttf termsyn tewi-font tex-gyre tex-gyre-math theano tibetan-machine times-newer-roman tipa tlwg tt2020 ttf-envy-code-r ttf-tw-moe ttf_bitstream_vera twemoji-color-font twitter-color-emoji u001-font ubuntu_font_family ucs-fonts ultimate-oldschool-pc-font-pack undefined-medium unfonts-core uni-vga unifont unifont_upper unscii uw-ttyp0 vazir-code-font vazir-fonts vdrsymbols vegur victor-mono vistafonts vistafonts-chs vistafonts-cht vollkorn weather-icons work-sans wqy_microhei wqy_zenhei xits-math xkcd-font yanone-kaffeesatz zilla-slab; do nix build --option substituters https://cache.nixos.org -L --no-link --impure ".#$font" && nix build --option substituters https://cache.nixos.org -L --no-link --rebuild --impure ".#$font"; done
```

Here is the summary:
aileron - 404s
andagii - build failure
andika - build failure
ankacoder - build failure
ankacoder-condensed - build failure
annapurna-sil - build failuer
anonymousPro - 404s
aurulent-sans - build failure
babelstone-han - build failure
baekmuk-ttf - build failure
bakoma-ttf - build failure
barlow - build failure
behdad-fonts - build failure
borg-sans-mono - build failure
cabin - build failure
caladea - build failure
cascadia-code - build failure
charis-sil - build failure
cherry - build output nondeterministic
cm-unicode - build failure
comfortaa - build failure
comic-mono-font - build failure
comic-relief - build failure
courier-prime-unstable - build failure
Cozette - build failure
crimson - build failure
culmus - build failure
curie - build failure
d2codingfont - build failure
dancing-script - build failure
dina-font - build output nondeterministic
dosis - build failure
doulos-sil - build failure
eb-garamond - build failure
emacs-all-the-icons-fonts - build failure
emojione - build output nondeterministic
encode-sans - build failure
et-book - build failure
eunomia-font - build failure
ezra-sil - build failure
f5_6-font - build failure
fantasque-sans-mono - build failure
ferrum-font - build failure
fira - build failure
fira-code - build failure
fira-code-symbols - build failure
fira-mono - build failure
fraunces - build failure
galatia-sil - build failure
gandom-fonts - build failure
gelasio - build failure
gentium - build failure
gentium-book-basic - build failure
gyre-fonts - build failure
hack-font - build failure
hanazono - timed out trying to fetch from upstream
hasklig - build failure
hyperscript-font - build failure
ia-writer-duospace - build failure
ibm-plex - build failure
inriafonts - build failure
inter - build failure
ipaexfont - build failure
ipafont - build failure
iwona - 404s
JetBrainsMono - build failure
jost - build failure
junicode - build failure
kacst - build failure
kawkab-mono - build failure
khmeros - build failure
kreative-square-fonts-unstable - build failure
lalezar-fonts-unstable - build failure
lao - build failure
lato - build failure
libre-franklin - build failure
lklug-sinhala - build failure
lmmath - build failure
lmodern - build failure
luculent - build failure
manrope - build failure
marathi-cursive - build failure
material-design-icons - build failure
material-icons - build failure
medio-font - build failure
mno16 - build failure
mononoki - build failure
MPH - build failure
mro-unicode - build failure
myrica - build failure
nahid-fonts - build failure
nanum - build failure
national-park-typeface - build failure
nika-fonts - build failure
norwester - build failure
office-code-pro - build failure
oldsindhi - build failure
oldstandard - build failure
open-dyslexic - build failure
open-sans - build failure
openmoji (black) - build output nondeterministic
openmoji (color) - build output nondeterministic
orbitron - build failure
overpass - build failure
oxygenfonts - build failure
parastoo-fonts - build failure
paratype-pt-mono - build failure
paratype-pt-sans - build failure
paratype-pt-serif - build failure
penna-font - build failure
powerline-fonts - build failure
public-sans - build failure
quattrocento - build failure
quattrocento-sans - build failure
raleway - build failure
recursive - build failure
redhat-official - build failure
RhodiumLibre - build failure
roboto - build failure
rounded-mgenplus - build failure
route159-font - 404s
sahel-fonts - build failure
samim-fonts - build failure
sampradaya - build failure
scheherazade - build failure
scheherazade-new - build failure
seshat-font - build failure
shabnam-fonts - build failure
shrikhand - build failure
source-code-pro - build failure
source-han-code-jp - build failure
source-sans - build failure
source-sans-pro - build failure
source-serif - build failure
source-serif-pro - build failure
stix-otf - 404s
stix-two - build failure
sudo-font - build failure
tai-ahom - build failure
takao - build failure
tempora-lgc - build failure (maybe not fetchzip?)
tenderness-font - build failure
terminus-font-ttf - build failure
theano - build failure
tibentan-machine - build failure
times-newer-roman-unstable - build failure
TT2020 - build failure
ttf-bitstream-vera - build failure
twitter-color-emoji - build output nondeterministic
ultimate-oldschool-pc-font-pack - build failure
undefined-medium - build failure
unfonts-core - build failure
uw-ttyp0 - build output nondeterministic
vazir-code-font - build failure
vazir-fonts - build failure
vdrsymbols - build failure
vegur-font - 404s
victor-mono - hash mismatch
vollkorn - build failure
weather-icons - build failure
work-sans - build failure
wqy-microhei - build failure
wqy-zenhei - build failure
yanone-kaffeesatz - build failure
zilla-slab - build failure

That's approximately half of all font packages in nixpkgs master, and does not seem worth saving a hundred small derivations.
