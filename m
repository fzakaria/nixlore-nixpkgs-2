From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Wed, 17 Mar 2021 12:05:13 +0000
Message-ID: <108366.c801029129@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#issuecomment-801029129
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel Sorry for the ping but I could need some help from a Qt maintainer.

[`b3ee755`](https://github.com/NixOS/nixpkgs/pull/108366/commits/b3ee7558475d47907cc25124b850eac61bfeac34#diff-44c732561d1011ad0701dda2bdadaefad111a90b511c0c49e80c3e66e2844188) has a change to a qtbase patch. It's been awhile so I'll have to read that code again & test things but I think the diff to that patch may boil down to \~ this after some cleanup:
```patch
   defineTest(qtPrepareTool) {
       cmd = $$eval(QT_TOOL.$${2}.binary)
       isEmpty(cmd) {
  -        cmd = $$[QT_HOST_BINS]/$$2
- +        cmd = $$system("command -v $$2")
+ +        cmd = $$system("command -v $${2}.pl")
-          exists($${cmd}.pl) {
-              $${1}_EXE = $${cmd}.pl
-              cmd = perl -w $$system_path($${cmd}.pl)
+ -        exists($${cmd}.pl) {
+ -            $${1}_EXE = $${cmd}.pl
+ -            cmd = perl -w $$system_path($${cmd}.pl)
+ +        exists($${cmd}) {
+ +            $${1}_EXE = $${cmd}
+ +            cmd = perl -w $$system_path($${cmd})
```
The original patch ignores that `$$2` is only an incomplete program name because the `.pl` extension of the tool will be missing from the function call, so e.g. `command -v syncqt` would never find Qt's `syncqt.pl` script. I'd prefer to move this fix + iirc `fixShebang`ing Qt's Perl scripts into a separate PR due to the amount of rebuilding it'll causes.

[`pkgs/development/libraries/qt-5/README.md`](https://github.com/NixOS/nixpkgs/blob/b9a840e8cebeacc1a0f64ec7848cd3dabe32a747/pkgs/development/libraries/qt-5/README.md) has instructions for Qt patches but they seem outdated, with your linked qt forks only going up to 5.9. Is there a different/updated workflow for this and the documentation is just lacking behind? If the patches are still being generated from a fork somewhere then I'm afraid that a major version bump to Qt may reintroduce the wrong patch if i just overwrite `pkgs/development/libraries/qt-5/5.1{2,4,5}/qtbase.patch.d/0003-qtbase-mkspecs.patch`.
