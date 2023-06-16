From: "howarddo2208" <howarddo2208@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: po4a on Darwin
Date: Fri, 16 Jun 2023 09:57:49 +0000
Message-ID: <236560.c1594429452@nixpkgs.nixlore.dev>
In-Reply-To: <236560@nixpkgs.nixlore.dev>
References: <236560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236560#issuecomment-1594429452
X-GitHub-Login: howarddo2208
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this too on Darwin
```
error: builder for '/nix/store/86sf71kz79yyvrgmgv20awb6jl6iyjx1-perl5.36.0-po4a-0.62.drv' failed with exit code 255;
       last 10 log lines:
       > t/cfg-single.t      (Wstat: 2048 (exited 8) Tests: 52 Failed: 8)
       >   Failed tests:  1-8
       >   Non-zero exit status: 8
       > t/cfg-split.t       (Wstat: 2048 (exited 8) Tests: 40 Failed: 8)
       >   Failed tests:  1-8
       >   TODO passed:   12, 32
       >   Non-zero exit status: 8
       > Files=29, Tests=309, 337 wallclock secs ( 0.82 usr  0.28 sys + 182.76 cusr 136.93 csys = 320.79 CPU)
       > Result: FAIL
       > Failed 3/29 test programs. 24/309 subtests failed.
       For full logs, run 'nix-store -l /nix/store/86sf71kz79yyvrgmgv20awb6jl6iyjx1-perl5.36.0-po4a-0.62.drv'.
error: 1 dependencies of derivation '/nix/store/chvlb1whxiffk7wnhi2bn3dp4arxfji4-util-linux-2.39.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9m3nir5mdgiw1yw2qzsg1gxi51qa8544-vifm-0.13.drv' failed to build
error: 1 dependencies of derivation '/nix/store/14iyppppqdh1kd7vr87784qflhaf87av-home-manager-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i8swdk4b99m8w29x2l3pap6jc128ha26-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z333xwz75di1mjyrlvbj09g1v5gk01ql-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jjpn90pagqjh5j2zr78icfs2rx9gryyq-home-manager-generation.drv' failed to build
```
here's the log of po4a-0.62.drv
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/p5jv1kq7drnnw8plqgfas3w1b44fhzsh-po4a-0.62.tar.gz
source root is po4a-0.62
setting SOURCE_DATE_EPOCH to timestamp 1607354694 of file po4a-0.62/t/t-13-plural/pod4.fr
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/kkdr52dk025102sdbkwlgf2cyy5ydfl4-df7433b58f6570558d44b6aac885c2a8f7862e51.patch
patching file Po4aBuilder.pm
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
patching ./Build.PL...
patching ./msguntypot...
patching ./po4a-translate...
patching ./po4a...
patching ./po4a-updatepo...
patching ./po4a-gettextize...
patching ./t/fmt-sgml.t...
patching ./t/cfg-args.t...
patching ./t/12-msguntypot.t...
patching ./t/charset.t...
patching ./t/fmt-man.t...
patching ./t/add.t...
patching ./t/fmt-halibut.t...
patching ./t/fmt-ini.t...
patching ./t/fmt-asciidoc.t...
patching ./t/cfg-single.t...
patching ./t/13-plural.t...
patching ./t/fmt-txt-fortunes.t...
patching ./t/fmt-rubydoc.t...
patching ./t/fmt-xml-dia.t...
patching ./t/fmt-wml.t...
patching ./t/cfg-split.t...
patching ./t/cfg-multi.t...
patching ./t/fmt-pod.t...
patching ./t/core-porefs.t...
patching ./scripts/po4a-display-man...
patching ./scripts/po4a-display-pod...
patching ./scripts/msgsearch...
patching ./lib/Locale/Po4a/TransTractor.pm...
patching ./lib/Locale/Po4a/Texinfo.pm...
patching ./lib/Locale/Po4a/Guide.pm...
patching ./lib/Locale/Po4a/Xhtml.pm...
patching ./lib/Locale/Po4a/Sgml.pm...
patching ./lib/Locale/Po4a/TeX.pm...
patching ./lib/Locale/Po4a/InProgress/Debconf.pm...
patching ./lib/Locale/Po4a/InProgress/NewsDebian.pm...
patching ./lib/Locale/Po4a/Dia.pm...
patching ./lib/Locale/Po4a/Man.pm...
patching ./lib/Locale/Po4a/Docbook.pm...
patching ./lib/Locale/Po4a/Xml.pm...
patching ./lib/Locale/Po4a/Wml.pm...
patching ./lib/Locale/Po4a/Halibut.pm...
patching ./lib/Locale/Po4a/Text.pm...
patching ./lib/Locale/Po4a/LaTeX.pm...
patching ./lib/Locale/Po4a/BibTeX.pm...
patching ./lib/Locale/Po4a/AsciiDoc.pm...
patching ./po4a-normalize...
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
```
