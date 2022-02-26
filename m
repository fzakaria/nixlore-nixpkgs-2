From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] hadoop: add aarch64 support
Date: Sat, 26 Feb 2022 00:23:04 +0000
Message-ID: <158613.c1051392810@nixpkgs.nixlore.dev>
In-Reply-To: <158613@nixpkgs.nixlore.dev>
References: <158613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158613#issuecomment-1051392810
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great feedback!

I had to keep the `isLinux` check to prevent `autoPatchelfHook` from running on darwin (which causes a crash). If we don't have that check, then even with the `patchelf` call in `libPatches` guarded, we still get this error:

```console
$ nix log /nix/store/3xmyasz6bxsfq0608krxv7pbs9kbx4by-hadoop-3.3.1.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/7i751wf2lyx1rfkm2207rb51vbckzch5-hadoop-3.3.1-aarch64.tar.gz
source root is hadoop-3.3.1
setting SOURCE_DATE_EPOCH to timestamp 1623758040 of file hadoop-3.3.1/share/doc/hadoop/project-reports.html
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
no Makefile, doing nothing
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
no Makefile or custom checkPhase, doing nothing
@nix { "action": "setPhase", "phase": "installPhase" }
installing
/nix/store/0qlq4s175mzlx9g0aqcdk95j92g1z7mf-stdenv-darwin/setup: line 1378: patchelf: command not found
```
