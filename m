From: "gallexme" <gallexme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perl package po4a does not build on every machine(same hash)
Date: Mon, 28 Aug 2023 21:50:50 +0000
Message-ID: <252044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252044
X-GitHub-Login: gallexme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64-linux Nixos Unstable

while rebuilding from source the whole system
 icame upon this issue while it tried building util-linux,
 the package somehow does not built on my desktop unless i build it from inside a docker container, works fine on 2 other machines , no overlays used, derivation hashes and of the inputs all seem to match between a failing build and those which work,  i can substitute it without issues from the hydra cache since the derivation is equal(afaik), see here it works fine
https://media.discordapp.net/attachments/570351733780381697/1145778215990874163/image.png?width=2506&height=1130

build log:
nix log /nix/store/cmhsappwwdnz6gdda87gjpgvpxlfr4l5-perl5.38.0-po4a-0.62.drv
```
bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/p5jv1kq7drnnw8plqgfas3w1b44fhzsh-po4a-0.62.tar.gz
source root is po4a-0.62
setting SOURCE_DATE_EPOCH to timestamp 1607354694 of file po4a-0.62/t/Testhelper.pm
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/kkdr52dk025102sdbkwlgf2cyy5ydfl4-df7433b58f6570558d44b6aac885c2a8f7862e51.patch
patching file Po4aBuilder.pm
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
patching ./po4a...
patching ./po4a-normalize...
patching ./Build.PL...
patching ./po4a-translate...
patching ./po4a-gettextize...
patching ./lib/Locale/Po4a/AsciiDoc.pm...
patching ./lib/Locale/Po4a/TransTractor.pm...
patching ./lib/Locale/Po4a/Xml.pm...
patching ./lib/Locale/Po4a/Dia.pm...
patching ./lib/Locale/Po4a/Sgml.pm...
patching ./lib/Locale/Po4a/Halibut.pm...
patching ./lib/Locale/Po4a/Guide.pm...
patching ./lib/Locale/Po4a/Docbook.pm...
patching ./lib/Locale/Po4a/BibTeX.pm...
patching ./lib/Locale/Po4a/TeX.pm...
patching ./lib/Locale/Po4a/LaTeX.pm...
patching ./lib/Locale/Po4a/Xhtml.pm...
patching ./lib/Locale/Po4a/Wml.pm...
patching ./lib/Locale/Po4a/Texinfo.pm...
patching ./lib/Locale/Po4a/Man.pm...
patching ./lib/Locale/Po4a/Text.pm...
patching ./lib/Locale/Po4a/InProgress/NewsDebian.pm...
patching ./lib/Locale/Po4a/InProgress/Debconf.pm...
patching ./msguntypot...
patching ./po4a-updatepo...
patching ./t/fmt-pod.t...
patching ./t/fmt-ini.t...
patching ./t/13-plural.t...
patching ./t/charset.t...
patching ./t/core-porefs.t...
patching ./t/cfg-multi.t...
patching ./t/12-msguntypot.t...
patching ./t/cfg-split.t...
patching ./t/fmt-wml.t...
patching ./t/cfg-args.t...
patching ./t/add.t...
patching ./t/cfg-single.t...
patching ./t/fmt-sgml.t...
patching ./t/fmt-halibut.t...
patching ./t/fmt-txt-fortunes.t...
patching ./t/fmt-asciidoc.t...
patching ./t/fmt-rubydoc.t...
patching ./t/fmt-xml-dia.t...
patching ./t/fmt-man.t...
patching ./scripts/po4a-display-man...
patching ./scripts/po4a-display-pod...
patching ./scripts/msgsearch...
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Checking prerequisites...
  recommends:
    *  Term::ReadKey is not installed

ERRORS/WARNINGS FOUND IN PREREQUISITES.  You may wish to install the versions
of the modules indicated above before proceeding with this installation

Run 'Build installdeps' to install missing prerequisites.

Created MYMETA.yml and MYMETA.json
Creating new 'Build' script for 'po4a' version '0.62'
Created META.yml and META.json
 (1343 entries)
Discard blib/man/ca/man1/po4a-display-man.xml (6 of 24 strings; only 25% 
translated; need 80%).
Discard blib/man/ca/man1/po4a-display-pod.xml (6 of 23 strings; only 26.08% 
translated; need 80%).
Discard blib/man/ca/man1/po4a.1p.pod (43 of 195 strings; only 22.05% 
translated; need 80%).
Discard blib/man/ca/man1/po4a-gettextize.1p.pod (36 of 77 strings; only 
46.75% translated; need 80%).
Discard blib/man/ca/man1/po4a-normalize.1p.pod (27 of 35 strings; only 
77.14% translated; need 80%).
Discard blib/man/ca/man1/po4a-updatepo.1p.pod (37 of 59 strings; only 62.71%
translated; need 80%).
Discard blib/man/ca/man1/msguntypot.1p.pod (9 of 36 strings; only 25% 
translated; need 80%).
Discard blib/man/ca/man7/po4a.7.pod (39 of 157 strings; only 24.84% 
translated; need 80%).
Discard blib/man/ca/man3/Locale::Po4a::AsciiDoc.3pm.pod (11 of 50 strings; 
only 22% translated; need 80%).
Discard blib/man/ca/man3/Locale::Po4a::BibTeX.3pm.pod (11 of 15 strings; 
only 73.33% translated; need 80%).
Discard blib/man/ca/man3/Locale::Po4a::Chooser.3pm.pod (12 of 16 strings; 
only 75% translated; need 80%).
Discard blib/man/ca/man3/Locale::Po4a::Common.3pm.pod (20 of 32 strings; 
only 62.5% translated; need 80%).
Discard blib/man/ca/man3/Locale::Po4a::Docbook.3pm.pod (14 of 21 strings; 
only 66.66% translated; need 80%).
Discard blib/man/ca/man3/Locale::Po4a::Halibut.3pm.pod (11 of 20 strings; 
only 55% translated; need 80%).
Discard blib/man/ca/man3/Locale::Po4a::Ini.3pm.pod (7 of 14 strings; only 
50% translated; need 80%).
Discard blib/man/ca/man3/Locale::Po4a::Man.3pm.pod (61 of 113 strings; only 
53.98% translated; need 80%).
Discard blib/man/ca/man3/Locale::Po4a::Po.3pm.pod (77 of 102 strings; only 
75.49% translated; need 80%).
Discard blib/man/ca/man3/Locale::Po4a::Sgml.3pm.pod (42 of 60 strings; only 
70% translated; need 80%).
Discard blib/man/ca/man3/Locale::Po4a::TeX.3pm.pod (73 of 124 strings; only 
58.87% translated; need 80%).
Discard blib/man/ca/man3/Locale::Po4a::Texinfo.3pm.pod (12 of 16 strings; 
only 75% translated; need 80%).
Discard blib/man/ca/man3/Locale::Po4a::Text.3pm.pod (16 of 45 strings; only 
35.55% translated; need 80%).
Discard blib/man/ca/man3/Locale::Po4a::Wml.3pm.pod (10 of 15 strings; only 
66.66% translated; need 80%).
Discard blib/man/ca/man3/Locale::Po4a::Xhtml.3pm.pod (14 of 21 strings; only
66.66% translated; need 80%).
Discard blib/man/ca/man3/Locale::Po4a::Xml.3pm.pod (116 of 190 strings; only
61.05% translated; need 80%).
Discard blib/man/es/man1/po4a-display-pod.xml (17 of 23 strings; only 73.91%
translated; need 80%).
Discard blib/man/es/man1/po4a.1p.pod (126 of 195 strings; only 64.61% 
translated; need 80%).
Discard blib/man/es/man1/po4a-gettextize.1p.pod (49 of 77 strings; only 
63.63% translated; need 80%).
Discard blib/man/es/man7/po4a.7.pod (58 of 157 strings; only 36.94% 
translated; need 80%).
Discard blib/man/es/man3/Locale::Po4a::AsciiDoc.3pm.pod (36 of 50 strings; 
only 72% translated; need 80%).
Discard blib/man/hr/man1/po4a-display-man.xml (0 of 24 strings; only 0% 
translated; need 80%).
Discard blib/man/hr/man1/po4a-display-pod.xml (0 of 23 strings; only 0% 
translated; need 80%).
Discard blib/man/hr/man1/po4a.1p.pod (0 of 195 strings; only 0% translated; 
need 80%).
Discard blib/man/hr/man1/po4a-gettextize.1p.pod (0 of 77 strings; only 0% 
translated; need 80%).
Discard blib/man/hr/man1/po4a-normalize.1p.pod (1 of 35 strings; only 2.85% 
translated; need 80%).
Discard blib/man/hr/man1/po4a-translate.1p.pod (1 of 60 strings; only 1.66% 
translated; need 80%).
Discard blib/man/hr/man1/po4a-updatepo.1p.pod (1 of 59 strings; only 1.69% 
translated; need 80%).
Discard blib/man/hr/man1/msguntypot.1p.pod (0 of 36 strings; only 0% 
translated; need 80%).
Discard blib/man/hr/man7/po4a.7.pod (1 of 157 strings; only 0.63% 
translated; need 80%).
Discard blib/man/hr/man3/Locale::Po4a::AsciiDoc.3pm.pod (1 of 50 strings; 
only 2% translated; need 80%).
Discard blib/man/hr/man3/Locale::Po4a::BibTeX.3pm.pod (1 of 15 strings; only
6.66% translated; need 80%).
Discard blib/man/hr/man3/Locale::Po4a::Chooser.3pm.pod (0 of 16 strings; 
only 0% translated; need 80%).
Discard blib/man/hr/man3/Locale::Po4a::Common.3pm.pod (0 of 32 strings; only
0% translated; need 80%).
Discard blib/man/hr/man3/Locale::Po4a::Dia.3pm.pod (1 of 18 strings; only 
5.55% translated; need 80%).
Discard blib/man/hr/man3/Locale::Po4a::Docbook.3pm.pod (1 of 21 strings; 
only 4.76% translated; need 80%).
Discard blib/man/hr/man3/Locale::Po4a::Guide.3pm.pod (1 of 16 strings; only 
6.25% translated; need 80%).
Discard blib/man/hr/man3/Locale::Po4a::Halibut.3pm.pod (1 of 20 strings; 
only 5% translated; need 80%).
Discard blib/man/hr/man3/Locale::Po4a::Ini.3pm.pod (0 of 14 strings; only 0%
translated; need 80%).
Discard blib/man/hr/man3/Locale::Po4a::KernelHelp.3pm.pod (0 of 13 strings; 
only 0% translated; need 80%).
Discard blib/man/hr/man3/Locale::Po4a::LaTeX.3pm.pod (1 of 14 strings; only 
7.14% translated; need 80%).
Discard blib/man/hr/man3/Locale::Po4a::Man.3pm.pod (1 of 113 strings; only 
0.88% translated; need 80%).
Discard blib/man/hr/man3/Locale::Po4a::Po.3pm.pod (0 of 102 strings; only 0%
translated; need 80%).
Discard blib/man/hr/man3/Locale::Po4a::Pod.3pm.pod (0 of 42 strings; only 0%
translated; need 80%).
Discard blib/man/hr/man3/Locale::Po4a::Sgml.3pm.pod (1 of 60 strings; only 
1.66% translated; need 80%).
Discard blib/man/hr/man3/Locale::Po4a::TeX.3pm.pod (1 of 124 strings; only 
0.8% translated; need 80%).
Discard blib/man/hr/man3/Locale::Po4a::Texinfo.3pm.pod (1 of 16 strings; 
only 6.25% translated; need 80%).
Discard blib/man/hr/man3/Locale::Po4a::Text.3pm.pod (1 of 45 strings; only 
2.22% translated; need 80%).
Discard blib/man/hr/man3/Locale::Po4a::TransTractor.3pm.pod (1 of 157 
strings; only 0.63% translated; need 80%).
Discard blib/man/hr/man3/Locale::Po4a::Wml.3pm.pod (1 of 15 strings; only 
6.66% translated; need 80%).
Discard blib/man/hr/man3/Locale::Po4a::Xhtml.3pm.pod (1 of 21 strings; only 
4.76% translated; need 80%).
Discard blib/man/hr/man3/Locale::Po4a::Xml.3pm.pod (1 of 190 strings; only 
0.52% translated; need 80%).
Discard blib/man/hu/man1/po4a-display-man.xml (8 of 24 strings; only 33.33% 
translated; need 80%).
Discard blib/man/hu/man1/po4a-display-pod.xml (6 of 23 strings; only 26.08% 
translated; need 80%).
Discard blib/man/hu/man1/po4a.1p.pod (1 of 195 strings; only 0.51% 
translated; need 80%).
Discard blib/man/hu/man1/po4a-gettextize.1p.pod (1 of 77 strings; only 1.29%
translated; need 80%).
Discard blib/man/hu/man1/po4a-normalize.1p.pod (2 of 35 strings; only 5.71% 
translated; need 80%).
Discard blib/man/hu/man1/po4a-translate.1p.pod (2 of 60 strings; only 3.33% 
translated; need 80%).
Discard blib/man/hu/man1/po4a-updatepo.1p.pod (2 of 59 strings; only 3.38% 
translated; need 80%).
Discard blib/man/hu/man1/msguntypot.1p.pod (1 of 36 strings; only 2.77% 
translated; need 80%).
Discard blib/man/hu/man7/po4a.7.pod (1 of 157 strings; only 0.63% 
translated; need 80%).
Discard blib/man/hu/man3/Locale::Po4a::AsciiDoc.3pm.pod (2 of 50 strings; 
only 4% translated; need 80%).
Discard blib/man/hu/man3/Locale::Po4a::BibTeX.3pm.pod (2 of 15 strings; only
13.33% translated; need 80%).
Discard blib/man/hu/man3/Locale::Po4a::Chooser.3pm.pod (1 of 16 strings; 
only 6.25% translated; need 80%).
Discard blib/man/hu/man3/Locale::Po4a::Common.3pm.pod (1 of 32 strings; only
3.12% translated; need 80%).
Discard blib/man/hu/man3/Locale::Po4a::Dia.3pm.pod (2 of 18 strings; only 
11.11% translated; need 80%).
Discard blib/man/hu/man3/Locale::Po4a::Docbook.3pm.pod (2 of 21 strings; 
only 9.52% translated; need 80%).
Discard blib/man/hu/man3/Locale::Po4a::Guide.3pm.pod (2 of 16 strings; only 
12.5% translated; need 80%).
Discard blib/man/hu/man3/Locale::Po4a::Halibut.3pm.pod (2 of 20 strings; 
only 10% translated; need 80%).
Discard blib/man/hu/man3/Locale::Po4a::Ini.3pm.pod (1 of 14 strings; only 
7.14% translated; need 80%).
Discard blib/man/hu/man3/Locale::Po4a::KernelHelp.3pm.pod (1 of 13 strings; 
only 7.69% translated; need 80%).
Discard blib/man/hu/man3/Locale::Po4a::LaTeX.3pm.pod (2 of 14 strings; only 
14.28% translated; need 80%).
Discard blib/man/hu/man3/Locale::Po4a::Man.3pm.pod (2 of 113 strings; only 
1.76% translated; need 80%).
Discard blib/man/hu/man3/Locale::Po4a::Po.3pm.pod (1 of 102 strings; only 
0.98% translated; need 80%).
Discard blib/man/hu/man3/Locale::Po4a::Pod.3pm.pod (1 of 42 strings; only 
2.38% translated; need 80%).
Discard blib/man/hu/man3/Locale::Po4a::Sgml.3pm.pod (2 of 60 strings; only 
3.33% translated; need 80%).
Discard blib/man/hu/man3/Locale::Po4a::TeX.3pm.pod (2 of 124 strings; only 
1.61% translated; need 80%).
Discard blib/man/hu/man3/Locale::Po4a::Texinfo.3pm.pod (2 of 16 strings; 
only 12.5% translated; need 80%).
Discard blib/man/hu/man3/Locale::Po4a::Text.3pm.pod (2 of 45 strings; only 
4.44% translated; need 80%).
Discard blib/man/hu/man3/Locale::Po4a::TransTractor.3pm.pod (2 of 157 
strings; only 1.27% translated; need 80%).
Discard blib/man/hu/man3/Locale::Po4a::Wml.3pm.pod (2 of 15 strings; only 
13.33% translated; need 80%).
Discard blib/man/hu/man3/Locale::Po4a::Xhtml.3pm.pod (2 of 21 strings; only 
9.52% translated; need 80%).
Discard blib/man/hu/man3/Locale::Po4a::Xml.3pm.pod (2 of 190 strings; only 
1.05% translated; need 80%).
Discard blib/man/it/man7/po4a.7.pod (88 of 157 strings; only 56.05% 
translated; need 80%).
Discard blib/man/it/man3/Locale::Po4a::Man.3pm.pod (62 of 113 strings; only 
54.86% translated; need 80%).
Discard blib/man/it/man3/Locale::Po4a::Po.3pm.pod (37 of 102 strings; only 
36.27% translated; need 80%).
Discard blib/man/it/man3/Locale::Po4a::TeX.3pm.pod (95 of 124 strings; only 
76.61% translated; need 80%).
Discard blib/man/it/man3/Locale::Po4a::Text.3pm.pod (21 of 45 strings; only 
46.66% translated; need 80%).
Discard blib/man/it/man3/Locale::Po4a::TransTractor.3pm.pod (35 of 157 
strings; only 22.29% translated; need 80%).
Discard blib/man/it/man3/Locale::Po4a::Xhtml.3pm.pod (16 of 21 strings; only
76.19% translated; need 80%).
Discard blib/man/it/man3/Locale::Po4a::Xml.3pm.pod (96 of 190 strings; only 
50.52% translated; need 80%).
Discard blib/man/ja/man1/po4a-display-man.xml (16 of 24 strings; only 66.66%
translated; need 80%).
Discard blib/man/ja/man1/po4a-display-pod.xml (17 of 23 strings; only 73.91%
translated; need 80%).
Discard blib/man/ja/man1/po4a.1p.pod (92 of 195 strings; only 47.17% 
translated; need 80%).
Discard blib/man/ja/man1/po4a-gettextize.1p.pod (46 of 77 strings; only 
59.74% translated; need 80%).
Discard blib/man/ja/man7/po4a.7.pod (48 of 157 strings; only 30.57% 
translated; need 80%).
Discard blib/man/ja/man3/Locale::Po4a::AsciiDoc.3pm.pod (37 of 50 strings; 
only 74% translated; need 80%).
Discard blib/man/ja/man3/Locale::Po4a::Docbook.3pm.pod (16 of 21 strings; 
only 76.19% translated; need 80%).
Discard blib/man/nb/man1/po4a-display-man.xml (13 of 24 strings; only 54.16%
translated; need 80%).
Discard blib/man/nb/man1/po4a-display-pod.xml (12 of 23 strings; only 52.17%
translated; need 80%).
Discard blib/man/nb/man1/po4a.1p.pod (7 of 195 strings; only 3.58% 
translated; need 80%).
Discard blib/man/nb/man1/po4a-gettextize.1p.pod (5 of 77 strings; only 6.49%
translated; need 80%).
Discard blib/man/nb/man1/po4a-normalize.1p.pod (6 of 35 strings; only 17.14%
translated; need 80%).
Discard blib/man/nb/man1/po4a-translate.1p.pod (6 of 60 strings; only 10% 
translated; need 80%).
Discard blib/man/nb/man1/po4a-updatepo.1p.pod (6 of 59 strings; only 10.16% 
translated; need 80%).
Discard blib/man/nb/man1/msguntypot.1p.pod (4 of 36 strings; only 11.11% 
translated; need 80%).
Discard blib/man/nb/man7/po4a.7.pod (3 of 157 strings; only 1.91% 
translated; need 80%).
Discard blib/man/nb/man3/Locale::Po4a::AsciiDoc.3pm.pod (5 of 50 strings; 
only 10% translated; need 80%).
Discard blib/man/nb/man3/Locale::Po4a::BibTeX.3pm.pod (5 of 15 strings; only
33.33% translated; need 80%).
Discard blib/man/nb/man3/Locale::Po4a::Chooser.3pm.pod (4 of 16 strings; 
only 25% translated; need 80%).
Discard blib/man/nb/man3/Locale::Po4a::Common.3pm.pod (4 of 32 strings; only
12.5% translated; need 80%).
Discard blib/man/nb/man3/Locale::Po4a::Dia.3pm.pod (5 of 18 strings; only 
27.77% translated; need 80%).
Discard blib/man/nb/man3/Locale::Po4a::Docbook.3pm.pod (5 of 21 strings; 
only 23.8% translated; need 80%).
Discard blib/man/nb/man3/Locale::Po4a::Guide.3pm.pod (5 of 16 strings; only 
31.25% translated; need 80%).
Discard blib/man/nb/man3/Locale::Po4a::Halibut.3pm.pod (5 of 20 strings; 
only 25% translated; need 80%).
Discard blib/man/nb/man3/Locale::Po4a::Ini.3pm.pod (4 of 14 strings; only 
28.57% translated; need 80%).
Discard blib/man/nb/man3/Locale::Po4a::KernelHelp.3pm.pod (4 of 13 strings; 
only 30.76% translated; need 80%).
Discard blib/man/nb/man3/Locale::Po4a::LaTeX.3pm.pod (5 of 14 strings; only 
35.71% translated; need 80%).
Discard blib/man/nb/man3/Locale::Po4a::Man.3pm.pod (5 of 113 strings; only 
4.42% translated; need 80%).
Discard blib/man/nb/man3/Locale::Po4a::Po.3pm.pod (3 of 102 strings; only 
2.94% translated; need 80%).
Discard blib/man/nb/man3/Locale::Po4a::Pod.3pm.pod (4 of 42 strings; only 
9.52% translated; need 80%).
Discard blib/man/nb/man3/Locale::Po4a::Sgml.3pm.pod (5 of 60 strings; only 
8.33% translated; need 80%).
Discard blib/man/nb/man3/Locale::Po4a::TeX.3pm.pod (5 of 124 strings; only 
4.03% translated; need 80%).
Discard blib/man/nb/man3/Locale::Po4a::Texinfo.3pm.pod (5 of 16 strings; 
only 31.25% translated; need 80%).
Discard blib/man/nb/man3/Locale::Po4a::Text.3pm.pod (5 of 45 strings; only 
11.11% translated; need 80%).
Discard blib/man/nb/man3/Locale::Po4a::TransTractor.3pm.pod (4 of 157 
strings; only 2.54% translated; need 80%).
Discard blib/man/nb/man3/Locale::Po4a::Wml.3pm.pod (5 of 15 strings; only 
33.33% translated; need 80%).
Discard blib/man/nb/man3/Locale::Po4a::Xhtml.3pm.pod (5 of 21 strings; only 
23.8% translated; need 80%).
Discard blib/man/nb/man3/Locale::Po4a::Xml.3pm.pod (5 of 190 strings; only 
2.63% translated; need 80%).
Discard blib/man/pl/man1/po4a-display-man.xml (16 of 24 strings; only 66.66%
translated; need 80%).
Discard blib/man/pl/man1/po4a-display-pod.xml (17 of 23 strings; only 73.91%
translated; need 80%).
Discard blib/man/pl/man1/po4a.1p.pod (92 of 195 strings; only 47.17% 
translated; need 80%).
Discard blib/man/pl/man1/po4a-gettextize.1p.pod (46 of 77 strings; only 
59.74% translated; need 80%).
Discard blib/man/pl/man7/po4a.7.pod (49 of 157 strings; only 31.21% 
translated; need 80%).
Discard blib/man/pl/man3/Locale::Po4a::AsciiDoc.3pm.pod (20 of 50 strings; 
only 40% translated; need 80%).
Discard blib/man/pl/man3/Locale::Po4a::Docbook.3pm.pod (15 of 21 strings; 
only 71.42% translated; need 80%).
Discard blib/man/pl/man3/Locale::Po4a::Text.3pm.pod (35 of 45 strings; only 
77.77% translated; need 80%).
Discard blib/man/ru/man7/po4a.7.pod (85 of 157 strings; only 54.14% 
translated; need 80%).
Discard blib/man/ru/man3/Locale::Po4a::Common.3pm.pod (9 of 32 strings; only
28.12% translated; need 80%).
Discard blib/man/ru/man3/Locale::Po4a::Po.3pm.pod (30 of 102 strings; only 
29.41% translated; need 80%).
Discard blib/man/ru/man3/Locale::Po4a::Pod.3pm.pod (15 of 42 strings; only 
35.71% translated; need 80%).
Discard blib/man/ru/man3/Locale::Po4a::Sgml.3pm.pod (20 of 60 strings; only 
33.33% translated; need 80%).
Discard blib/man/ru/man3/Locale::Po4a::TeX.3pm.pod (26 of 124 strings; only 
20.96% translated; need 80%).
Discard blib/man/ru/man3/Locale::Po4a::Text.3pm.pod (14 of 45 strings; only 
31.11% translated; need 80%).
Discard blib/man/ru/man3/Locale::Po4a::TransTractor.3pm.pod (25 of 157 
strings; only 15.92% translated; need 80%).
Convert blib/man/de/man1/po4a-display-man.1 (online docbook.xsl file). Note: Writing po4a-display-man.1
Convert blib/man/de/man1/po4a-display-pod.1 (online docbook.xsl file). Note: Writing po4a-display-pod.1
Convert blib/man/es/man1/po4a-display-man.1 (online docbook.xsl file). Note: Writing po4a-display-man.1
Convert blib/man/fr/man1/po4a-display-man.1 (online docbook.xsl file). Note: Writing po4a-display-man.1
Convert blib/man/fr/man1/po4a-display-pod.1 (online docbook.xsl file). Note: Writing po4a-display-pod.1
Convert blib/man/it/man1/po4a-display-man.1 (online docbook.xsl file). Note: Writing po4a-display-man.1
Convert blib/man/it/man1/po4a-display-pod.1 (online docbook.xsl file). Note: Writing po4a-display-pod.1
Convert blib/man/man1/po4a-display-man.1 (online docbook.xsl file). Note: Writing po4a-display-man.1
Convert blib/man/man1/po4a-display-pod.1 (online docbook.xsl file). Note: Writing po4a-display-pod.1
Convert blib/man/nl/man1/po4a-display-man.1 (online docbook.xsl file). Note: Writing po4a-display-man.1
Convert blib/man/nl/man1/po4a-display-pod.1 (online docbook.xsl file). Note: Writing po4a-display-pod.1
Convert blib/man/pt/man1/po4a-display-man.1 (online docbook.xsl file). Note: Writing po4a-display-man.1
Convert blib/man/pt/man1/po4a-display-pod.1 (online docbook.xsl file). Note: Writing po4a-display-pod.1
Convert blib/man/pt_BR/man1/po4a-display-man.1 (online docbook.xsl file). Note: Writing po4a-display-man.1
Convert blib/man/pt_BR/man1/po4a-display-pod.1 (online docbook.xsl file). Note: Writing po4a-display-pod.1
Convert blib/man/ru/man1/po4a-display-man.1 (online docbook.xsl file). Note: Writing po4a-display-man.1
Convert blib/man/ru/man1/po4a-display-pod.1 (online docbook.xsl file). Note: Writing po4a-display-pod.1
Convert blib/man/sr_Cyrl/man1/po4a-display-man.1 (online docbook.xsl file). Note: Writing po4a-display-man.1
Convert blib/man/sr_Cyrl/man1/po4a-display-pod.1 (online docbook.xsl file). Note: Writing po4a-display-pod.1
Convert blib/man/uk/man1/po4a-display-man.1 (online docbook.xsl file). Note: Writing po4a-display-man.1
Convert blib/man/uk/man1/po4a-display-pod.1 (online docbook.xsl file). Note: Writing po4a-display-pod.1
Convert blib/man/zh_CHS/man1/po4a-display-man.1 (online docbook.xsl file). Note: Writing po4a-display-man.1
Convert blib/man/zh_CHS/man1/po4a-display-pod.1 (online docbook.xsl file). Note: Writing po4a-display-pod.1
XX Update po/bin/po4a.pot
-------------
po/bin (pot: 32558)
  af (7.94%): 19 translated messages, 41 fuzzy translations, 179 untranslated messages.
  ar (14.64%): 35 translated messages, 18 fuzzy translations, 186 untranslated messages.
  ca (48.53%): 116 translated messages, 48 fuzzy translations, 75 untranslated messages.
  cs (61.5%): 147 translated messages, 50 fuzzy translations, 42 untranslated messages.
  da (62.23%): 145 translated messages, 51 fuzzy translations, 37 untranslated messages.
  de (100%): 239 translated messages.
  eo (59.83%): 143 translated messages, 53 fuzzy translations, 43 untranslated messages.
  es (100%): 239 translated messages.
  et (66.52%): 159 translated messages, 47 fuzzy translations, 33 untranslated messages.
  eu (60.25%): 144 translated messages, 52 fuzzy translations, 43 untranslated messages.
  fr (100%): 239 translated messages.
  hr (100%): 239 translated messages.
  hu (100%): 239 translated messages.
  id (61.5%): 147 translated messages, 51 fuzzy translations, 41 untranslated messages.
  it (100%): 239 translated messages.
  ja (66.52%): 159 translated messages, 44 fuzzy translations, 36 untranslated messages.
  kn (7.94%): 19 translated messages, 52 fuzzy translations, 168 untranslated messages.
  ko (19.66%): 47 translated messages, 35 fuzzy translations, 157 untranslated messages.
  nb (100%): 239 translated messages.
  nl (100%): 239 translated messages.
  pl (66.52%): 159 translated messages, 47 fuzzy translations, 33 untranslated messages.
  pt (100%): 239 translated messages.
  pt_BR (100%): 239 translated messages.
  ru (91.63%): 219 translated messages, 6 fuzzy translations, 14 untranslated messages.
  sl (59.83%): 143 translated messages, 53 fuzzy translations, 43 untranslated messages.
  sr_Cyrl (100%): 239 translated messages.
  sv (64.85%): 155 translated messages, 47 fuzzy translations, 37 untranslated messages.
  uk (100%): 239 translated messages.
  vi (66.52%): 159 translated messages, 47 fuzzy translations, 33 untranslated messages.
  zh_CN (100%): 239 translated messages.
  zh_HK (3.34%): 8 translated messages, 38 fuzzy translations, 193 untranslated messages.
po/bin (pot: 32558)
 13 languages = 100%: de, es, fr, hr, hu, it, nb, nl, pt, pt_BR, sr_Cyrl, uk, zh_CN.
 1 language  >= 90%: ru (91%).
 11 languages >= 50%: cs (61%), da (62%), eo (59%), et (66%), eu (60%), id (61%), ja (66%), pl (66%), sl (59%), sv (64%), vi (66%).
 1 language  >= 33%: ca (48%).
 5 starting languages: af (7%), ar (14%), kn (7%), ko (19%), zh_HK (3%).
-------------
po/pod (pot: 267719)
  ca (47.28%): 635 translated messages, 208 fuzzy translations, 500 untranslated messages.
  de (100%): 1343 translated messages.
  es (80.49%): 1081 translated messages, 107 fuzzy translations, 155 untranslated messages.
  fr (100%): 1343 translated messages.
  hr (0.14%): 2 translated messages, 1341 untranslated messages.
  hu (0.74%): 10 translated messages, 7 fuzzy translations, 1326 untranslated messages.
  it (64.92%): 872 translated messages, 471 untranslated messages.
  ja (73.86%): 992 translated messages, 140 fuzzy translations, 211 untranslated messages.
  nb (1.56%): 21 translated messages, 8 fuzzy translations, 1314 untranslated messages.
  nl (99.62%): 1338 translated messages, 5 untranslated messages.
  pl (73.19%): 983 translated messages, 132 fuzzy translations, 228 untranslated messages.
  pt (99.92%): 1342 translated messages, 1 fuzzy translation.
  pt_BR (100%): 1343 translated messages.
  ru (61.2%): 822 translated messages, 11 fuzzy translations, 510 untranslated messages.
  sr_Cyrl (99.32%): 1334 translated messages, 9 untranslated messages.
  uk (100%): 1343 translated messages.
  zh_CHS (99.47%): 1336 translated messages, 7 untranslated messages.
po/pod (pot: 267719)
 4 languages = 100%: de, fr, pt_BR, uk.
 4 languages >= 95%: nl (99%), pt (99%), sr_Cyrl (99%), zh_CHS (99%).
 1 language  >= 80%: es (80%).
 2 languages >= 70%: ja (73%), pl (73%).
 2 languages >= 50%: it (64%), ru (61%).
 1 language  >= 33%: ca (47%).
 3 starting languages: hr (0%), hu (0%), nb (1%).
-------------
buildPhase completed in 2 minutes 44 seconds
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
t/01-classes.t ........ 
t/01-classes.t ........ 1/24 
                               
t/01-classes.t ........ ok
t/12-msguntypot.t ..... 
t/12-msguntypot.t ..... 1/? 
                              
t/12-msguntypot.t ..... ok
t/13-plural.t ......... 
t/13-plural.t ......... 1/? 
t/13-plural.t ......... 7/? 
                              
t/13-plural.t ......... ok
t/add.t ............... 
t/add.t ............... 1/? 
t/add.t ............... 7/? 
t/add.t ............... 14/? 
                              
t/add.t ............... ok
t/cfg-args.t .......... 
t/cfg-args.t .......... 1/? 
t/cfg-args.t .......... 4/? 
                             
t/cfg-args.t .......... ok
t/cfg-multi.t ......... 
t/cfg-multi.t ......... 1/? 
t/cfg-multi.t ......... 6/? 
t/cfg-multi.t ......... 14/? 
t/cfg-multi.t ......... 19/? 
t/cfg-multi.t ......... 25/? 
t/cfg-multi.t ......... 31/? 
t/cfg-multi.t ......... 38/? 
                              
t/cfg-multi.t ......... ok
t/cfg-single.t ........ 
t/cfg-single.t ........ 1/? 
t/cfg-single.t ........ 4/? 
t/cfg-single.t ........ 14/? 
t/cfg-single.t ........ 23/? 
t/cfg-single.t ........ 31/? 
t/cfg-single.t ........ 40/? 
t/cfg-single.t ........ 48/? 
                              
t/cfg-single.t ........ ok
t/cfg-split.t ......... 
t/cfg-split.t ......... 1/? 
t/cfg-split.t ......... 3/? 
t/cfg-split.t ......... 8/? 
t/cfg-split.t ......... 15/? 
t/cfg-split.t ......... 19/? 
t/cfg-split.t ......... 23/? 
t/cfg-split.t ......... 27/? 
t/cfg-split.t ......... 33/? 
t/cfg-split.t ......... 39/? 
                              
t/cfg-split.t ......... ok
t/charset.t ........... 
t/charset.t ........... 1/? 
t/charset.t ........... 6/? 
                              
t/charset.t ........... ok
t/core-porefs.t ....... 
t/core-porefs.t ....... 1/? 
t/core-porefs.t ....... 3/? 
                             
t/core-porefs.t ....... ok
t/fmt-asciidoc.t ...... 
t/fmt-asciidoc.t ...... 1/? 
t/fmt-asciidoc.t ...... 4/? 
t/fmt-asciidoc.t ...... 8/? 
t/fmt-asciidoc.t ...... 13/? 
t/fmt-asciidoc.t ...... 17/? 
                              
t/fmt-asciidoc.t ...... ok
t/fmt-docbook.t ....... 
t/fmt-docbook.t ....... 1/? 
t/fmt-docbook.t ....... 3/? 
                             
t/fmt-docbook.t ....... ok
t/fmt-halibut.t ....... 
t/fmt-halibut.t ....... 1/? 
                             
t/fmt-halibut.t ....... ok
t/fmt-ini.t ........... 
t/fmt-ini.t ........... 1/? 
                             
t/fmt-ini.t ........... ok
t/fmt-man.t ........... 
t/fmt-man.t ........... 1/? 
t/fmt-man.t ........... 2/? 
t/fmt-man.t ........... 8/? 
t/fmt-man.t ........... 12/? 
t/fmt-man.t ........... 17/? 
t/fmt-man.t ........... 21/? 
                              
t/fmt-man.t ........... ok
t/fmt-pod.t ........... 
t/fmt-pod.t ........... 1/? 
                             
t/fmt-pod.t ........... ok
t/fmt-rubydoc.t ....... 
t/fmt-rubydoc.t ....... 1/? 
                             
t/fmt-rubydoc.t ....... ok
t/fmt-sgml.t .......... 
    #   Failed test 'Provided command (retcode: 256)'
    #   at t/Testhelper.pm line 138.
    # Produced file tmp/fmt/sgml:
    # (end of tmp/fmt/sgml)
    # -------------------------------------------------------------

t/fmt-sgml.t .......... 1/?     # Looks like you failed 1 test of 6.

#   Failed test 'Format fmt/sgml/basic.sgml'
#   at t/Testhelper.pm line 510.
# Looks like you failed 1 test of 2.

                             
t/fmt-sgml.t .......... Dubious, test returned 1 (wstat 256, 0x100)
Failed 1/2 subtests 
t/fmt-tex.t ........... 
t/fmt-tex.t ........... 1/? 
t/fmt-tex.t ........... 2/? 
                             
t/fmt-tex.t ........... ok
t/fmt-texinfo.t ....... 
t/fmt-texinfo.t ....... 1/? 
                             
t/fmt-texinfo.t ....... ok
t/fmt-txt-fortunes.t .. 
t/fmt-txt-fortunes.t .. 1/? 
t/fmt-txt-fortunes.t .. 2/? 
                             
t/fmt-txt-fortunes.t .. ok
t/fmt-txt-markdown.t .. 
t/fmt-txt-markdown.t .. 1/? 
t/fmt-txt-markdown.t .. 3/? 
t/fmt-txt-markdown.t .. 8/? 
t/fmt-txt-markdown.t .. 13/? 
                              
t/fmt-txt-markdown.t .. ok
t/fmt-txt.t ........... 
t/fmt-txt.t ........... 1/? 
                             
t/fmt-txt.t ........... ok
t/fmt-wml.t ........... 
t/fmt-wml.t ........... 1/? 
                             
t/fmt-wml.t ........... ok
t/fmt-xhtml.t ......... 
t/fmt-xhtml.t ......... 1/? 
                             
t/fmt-xhtml.t ......... ok
t/fmt-xml-dia.t ....... 
t/fmt-xml-dia.t ....... 1/? 
                             
t/fmt-xml-dia.t ....... ok
t/fmt-xml.t ........... 
t/fmt-xml.t ........... 1/? 
t/fmt-xml.t ........... 5/? 
                             
t/fmt-xml.t ........... ok
t/fmt-yaml.t .......... 
t/fmt-yaml.t .......... 1/? 
t/fmt-yaml.t .......... 4/? 
                             
t/fmt-yaml.t .......... ok
t/pod.t ............... 
                             
t/pod.t ............... skipped: Test::Pod required for testing POD

Test Summary Report
-------------------
t/cfg-split.t       (Wstat: 0 Tests: 40 Failed: 0)
  TODO passed:   12, 32
t/fmt-sgml.t        (Wstat: 256 (exited 1) Tests: 2 Failed: 1)
  Failed test:  1
  Non-zero exit status: 1
Files=29, Tests=309, 47 wallclock secs ( 0.20 usr  0.04 sys + 68.43 cusr 11.71 csys = 80.38 CPU)
Result: FAIL
Failed 1/29 test programs. 1/309 subtests failed.

```
also checked md5sum of docker container and of my desktop and other machines they all match, and i cant see any difference in any of the hashes

also tried manually building it from nix develop
get the same error, with the perl prove  i could grab  a better log

prove -bv t/fmt-sgml.t
```

t/fmt-sgml.t ..
# Subtest: Format fmt/sgml/basic.sgml
    # Change directory to fmt/sgml
    ok 1 - Normalizing Format fmt/sgml/basic.sgml
    #   Pass: perl po4a-normalize -f sgml --quiet --pot t/tmp/fmt/sgml/basic.pot --localized t/tmp/fmt/sgml/basic.norm  basic.sgml > t/tmp/fmt/sgml/basic.norm.stderr 2>&1 (retcode: 0)
    ok 2 - Translating Format fmt/sgml/basic.sgml
    ok 3 -   Command: perl BUILDPATH/po4a-translate -f sgml  --master basic.sgml --po BUILDPATH/t/fmt/sgml/basic.po --localized BUILDPATH/t/tmp/fmt/sgml/basic.trans > BUILDPATH/t/tmp/fmt/sgml/basic.trans.stderr 2>&1
    ok 4 - perl BUILDPATH/po4a-updatepo -f sgml  --master basic.sgml --po BUILDPATH/t/tmp/fmt/sgml/basic.po_updated > BUILDPATH/t/tmp/fmt/sgml/update.stderr 2>&1
    # Change directory back to /home/moot/dev/depot_space/po4a-0.62/t
    ok 5 - diff -uN fmt/sgml/basic.norm.stderr BUILDPATH/t/tmp/fmt/sgml/basic.norm.stderr  > tmp/fmt/sgml/basic.cmd_output 2>&1
    not ok 6 - Provided command (retcode: 256)

    #   Failed test 'Provided command (retcode: 256)'
    #   at t/Testhelper.pm line 138.
    # Expected retcode: 0
    # FAILED command: PODIFF   fmt/sgml/basic.pot  tmp/fmt/sgml/basic.pot  > tmp/fmt/sgml/basic.cmd_output 2>&1
    # Command output:
    # | --- fmt/sgml/basic.pot	2020-12-07 16:24:54.000000000 +0100
    # | +++ tmp/fmt/sgml/basic.pot	2023-08-28 23:34:19.375391344 +0200
    # | @@ -45,39 +45,12 @@
    # |  "    "
    # |  msgstr ""
    # |
    # | -#. type: <author></author>
    # | -#: basic.sgml:19
    # | -msgid "&dhfirstname; &dhsurname;"
    # | -msgstr ""
    # | -
    # | -#. type: <copyright><holder>
    # | -#: basic.sgml:23
    # | -msgid "<year>2004, 2007</year>"
    # | -msgstr ""
    # | -
    # | -#. type: <holder></holder>
    # | -#: basic.sgml:23
    # | -#, no-wrap
    # | -msgid "&dhusername; and &dhuusername;"
    # | -msgstr ""
    # | -
    # | -#. type: <para></para>
    # | -#: basic.sgml:28
    # | -msgid "Help Options:"
    # | -msgstr ""
    # | -
    # | -#. type: <term></term>
    # | -#: basic.sgml:31
    # | -#, no-wrap
    # | -msgid "<option>-?</option> <option>--help</option>"
    # | -msgstr ""
    # | -
    # | -#. type: <para></para>
    # | -#: basic.sgml:33
    # | -msgid "Show help options."
    # | +#. type: <author><para>
    # | +#: basic.sgml:16
    # | +msgid "&listitem>"
    # |  msgstr ""
    # |
    # |  #. type: <para></para>
    # | -#: basic.sgml:39 basic.sgml:41
    # | +#: basic.sgml:19 basic.sgml:21
    # |  msgid "Test test1 test2 test3 test4."
    # |  msgstr ""
    # (end of output)
    # Produced file tmp/fmt/sgml:
    # (end of tmp/fmt/sgml)
    # -------------------------------------------------------------
    1..6
    # Looks like you failed 1 test of 6.
not ok 1 - Format fmt/sgml/basic.sgml

#   Failed test 'Format fmt/sgml/basic.sgml'
#   at t/Testhelper.pm line 510.
# Subtest: Format fmt/sgml/attributes-order.sgml
    # Change directory to fmt/sgml
    ok 1 - Normalizing Format fmt/sgml/attributes-order.sgml
    #   Pass: perl po4a-normalize -f sgml --quiet --pot t/tmp/fmt/sgml/attributes-order.pot --localized t/tmp/fmt/sgml/attributes-order.norm  attributes-order.sgml > t/tmp/fmt/sgml/attributes-order.norm.stderr 2>&1 (retcode: 0)
    ok 2 - Translating Format fmt/sgml/attributes-order.sgml
    ok 3 -   Command: perl BUILDPATH/po4a-translate -f sgml  --master attributes-order.sgml --po BUILDPATH/t/fmt/sgml/attributes-order.po --localized BUILDPATH/t/tmp/fmt/sgml/attributes-order.trans > BUILDPATH/t/tmp/fmt/sgml/attributes-order.trans.stderr 2>&1
    ok 4 - perl BUILDPATH/po4a-updatepo -f sgml  --master attributes-order.sgml --po BUILDPATH/t/tmp/fmt/sgml/attributes-order.po_updated > BUILDPATH/t/tmp/fmt/sgml/update.stderr 2>&1
    # Change directory back to /home/moot/dev/depot_space/po4a-0.62/t
    ok 5 - diff -uN fmt/sgml/attributes-order.norm.stderr BUILDPATH/t/tmp/fmt/sgml/attributes-order.norm.stderr  > tmp/fmt/sgml/attributes-order.cmd_output 2>&1
    ok 6 - PODIFF   fmt/sgml/attributes-order.pot  tmp/fmt/sgml/attributes-order.pot  > tmp/fmt/sgml/attributes-order.cmd_output 2>&1
    ok 7 - diff -u fmt/sgml/attributes-order.norm   tmp/fmt/sgml/attributes-order.norm  > tmp/fmt/sgml/attributes-order.cmd_output 2>&1
    ok 8 - diff -uN fmt/sgml/attributes-order.trans.stderr tmp/fmt/sgml/attributes-order.trans.stderr  > tmp/fmt/sgml/attributes-order.cmd_output 2>&1
    ok 9 - diff -uN fmt/sgml/attributes-order.trans tmp/fmt/sgml/attributes-order.trans  > tmp/fmt/sgml/attributes-order.cmd_output 2>&1
    ok 10 - PODIFF  fmt/sgml/attributes-order.po tmp/fmt/sgml/attributes-order.po_updated  > tmp/fmt/sgml/attributes-order.cmd_output 2>&1
    1..10
ok 2 - Format fmt/sgml/attributes-order.sgml
1..2
# Looks like you failed 1 test of 2.
Dubious, test returned 1 (wstat 256, 0x100)
Failed 1/2 subtests

Test Summary Report
-------------------
t/fmt-sgml.t (Wstat: 256 (exited 1) Tests: 2 Failed: 1)
  Failed test:  1
  Non-zero exit status: 1
Files=1, Tests=2,  0 wallclock secs ( 0.01 usr  0.01 sys +  0.49 cusr  0.11 csys =  0.62 CPU)
Result: FAIL

```
### Steps To Reproduce
```
nix-build '<nixpkgs>' -A perl538Packages.Po4a --check --keep-failed
```
while digging i also found that the guix team did disable that test sometime ago, im not sure if its relevant https://issues.guix.gnu.org/60448#5-lineno84, but its the only reference i could find about the issue online

also unsure if relevant but in nix-build-perl5.38.0-po4a-0.62.drv-0/po4a-0.62/t/tmp/fmt/sgml/
there is a file called basic.trans.stderr with this content
```
Your input po file /build/po4a-0.62/t/fmt/sgml/basic.po seems outdated (The amount of entries differ between files: 12 is not 7
). Please consider running po4a-updatepo to refresh it.
```attached the failed build too
[nix-build-perl5.38.0-po4a-0.62.drv-0.tar.gz](https://github.com/NixOS/nixpkgs/files/12458456/nix-build-perl5.38.0-po4a-0.62.drv-0.tar.gz)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252044
