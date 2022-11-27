From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wavebox: does not build
Date: Sun, 27 Nov 2022 01:41:56 +0000
Message-ID: <203120.c1328149517@nixpkgs.nixlore.dev>
In-Reply-To: <203120@nixpkgs.nixlore.dev>
References: <203120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203120#issuecomment-1328149517
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the link on my [fork](https://github.com/NixOS/nixpkgs/commit/be01a0e387e060c844fff8548e7356a99625da4a)
The build still fails for a different reason:
```console
[user@host nixpkgs]$ nix profile install .#wavebox
warning: Git tree '/home/mikilio/Src/nixpkgs' is dirty
error: builder for '/nix/store/ngh2xjwf7sl22r0x0wxcckgcmgqpby7d-wavebox-10.107.16.drv' failed with exit code 1;
       last 10 log lines:
       > 7 assertExecutable /nix/store/6jpgz0nfmbm1zy71b6ws5v2sm753rjwv-hook/nix-support/setup-hook
       > 43 makeShellWrapper /nix/store/6jpgz0nfmbm1zy71b6ws5v2sm753rjwv-hook/nix-support/setup-hook
       > 36 makeWrapper /nix/store/6jpgz0nfmbm1zy71b6ws5v2sm753rjwv-hook/nix-support/setup-hook
       > 88 _callImplicitHook /nix/store/48mnkga4kh84xyiqwzx8v7iv090i7z66-stdenv-linux/setup
       > 104 _eval /nix/store/48mnkga4kh84xyiqwzx8v7iv090i7z66-stdenv-linux/setup
       > 47 runHook /nix/store/48mnkga4kh84xyiqwzx8v7iv090i7z66-stdenv-linux/setup
       > 1268 fixupPhase /nix/store/48mnkga4kh84xyiqwzx8v7iv090i7z66-stdenv-linux/setup
       > 1398 genericBuild /nix/store/48mnkga4kh84xyiqwzx8v7iv090i7z66-stdenv-linux/setup
       > 2 main /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh
       >
       For full logs, run 'nix log /nix/store/ngh2xjwf7sl22r0x0wxcckgcmgqpby7d-wavebox-10.107.16.drv'.
```
The output of nix log: 
```console
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/d6br2pnifn27s115fqm2hzwg5h9kbg8j-Wavebox_10.107.16-2.tar.gz
source root is wavebox_10.107.16-2
setting SOURCE_DATE_EPOCH to timestamp 1668770118 of file wavebox_10.107.16-2/xdg-settings
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
no Makefile, doing nothing
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
glibPreInstallPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
@nix { "action": "setPhase", "phase": "dropIconThemeCache" }
dropIconThemeCache
@nix { "action": "setPhase", "phase": "glibPreFixupPhase" }
glibPreFixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
the symlink /nix/store/gap1yg8c77xqx7dmvg4yv3m7ykyqrrr8-wavebox-10.107.16/share/pixmaps/wavebox.png is broken, it points to /nix/store/gap1yg8c77xqx7dmvg4yv3m7ykyqrrr8-wavebox-10.107.16/opt>
rewriting symlink /nix/store/gap1yg8c77xqx7dmvg4yv3m7ykyqrrr8-wavebox-10.107.16/share/pixmaps/wavebox.png to be relative to /nix/store/gap1yg8c77xqx7dmvg4yv3m7ykyqrrr8-wavebox-10.107.16
strip is /nix/store/6hqyxsjip8psf7bs2ac367hzsly1np2v-binutils-wrapper-2.39/bin/strip
stripping (with command strip and flags -S) in  /nix/store/gap1yg8c77xqx7dmvg4yv3m7ykyqrrr8-wavebox-10.107.16/bin
patching script interpreter paths in /nix/store/gap1yg8c77xqx7dmvg4yv3m7ykyqrrr8-wavebox-10.107.16
/nix/store/gap1yg8c77xqx7dmvg4yv3m7ykyqrrr8-wavebox-10.107.16/opt/wavebox/cron/wavebox: interpreter directive changed from "#!/bin/sh" to "/nix/store/y0g1mvsr6vygr61f9znljik9kl0x0inc-bash-5>
/nix/store/gap1yg8c77xqx7dmvg4yv3m7ykyqrrr8-wavebox-10.107.16/opt/wavebox/xdg-mime: interpreter directive changed from "#!/bin/sh" to "/nix/store/y0g1mvsr6vygr61f9znljik9kl0x0inc-bash-5.1-p>
/nix/store/gap1yg8c77xqx7dmvg4yv3m7ykyqrrr8-wavebox-10.107.16/opt/wavebox/xdg-settings: interpreter directive changed from "#!/bin/sh" to "/nix/store/y0g1mvsr6vygr61f9znljik9kl0x0inc-bash-5>
/nix/store/gap1yg8c77xqx7dmvg4yv3m7ykyqrrr8-wavebox-10.107.16/opt/wavebox/wavebox-launcher: interpreter directive changed from "#!/bin/bash" to "/nix/store/y0g1mvsr6vygr61f9znljik9kl0x0inc->
checking for references to /build/ in /nix/store/gap1yg8c77xqx7dmvg4yv3m7ykyqrrr8-wavebox-10.107.16...

Builder called die: Cannot wrap '/nix/store/gap1yg8c77xqx7dmvg4yv3m7ykyqrrr8-wavebox-10.107.16/opt/wavebox/Wavebox' because it is not an executable file
Backtrace:
7 assertExecutable /nix/store/6jpgz0nfmbm1zy71b6ws5v2sm753rjwv-hook/nix-support/setup-hook
43 makeShellWrapper /nix/store/6jpgz0nfmbm1zy71b6ws5v2sm753rjwv-hook/nix-support/setup-hook
36 makeWrapper /nix/store/6jpgz0nfmbm1zy71b6ws5v2sm753rjwv-hook/nix-support/setup-hook
88 _callImplicitHook /nix/store/48mnkga4kh84xyiqwzx8v7iv090i7z66-stdenv-linux/setup
104 _eval /nix/store/48mnkga4kh84xyiqwzx8v7iv090i7z66-stdenv-linux/setup
47 runHook /nix/store/48mnkga4kh84xyiqwzx8v7iv090i7z66-stdenv-linux/setup
1268 fixupPhase /nix/store/48mnkga4kh84xyiqwzx8v7iv090i7z66-stdenv-linux/setup
1398 genericBuild /nix/store/48mnkga4kh84xyiqwzx8v7iv090i7z66-stdenv-linux/setup
2 main /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh
```
