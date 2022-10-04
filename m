From: "cstich" <cstich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Installation/Build Failure] libva1-minimal for installing steam-run (for playonlinux)
Date: Tue, 04 Oct 2022 16:41:04 +0000
Message-ID: <191505.c1267276103@nixpkgs.nixlore.dev>
In-Reply-To: <191505@nixpkgs.nixlore.dev>
References: <191505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191505#issuecomment-1267276103
X-GitHub-Login: cstich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if it is related but my steam build also fails when building libva-minimal.

````
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/rnjfs2snrhqifr5z2337qzjh021x68sv-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I m4 ${ACLOCAL_FLAGS}
aclocal: warning: couldn't open directory 'm4': No such file or directory
autoreconf: configure.ac: tracing
autoreconf: running: libtoolize --copy --force
libtoolize:   error: cannot list files: '/nix/store/3nb739np4xmhfn8fgliln7lwx820984b-libtool-2.4.7/share/libtool/build-aux'
autoreconf: error: libtoolize failed with exit status: 1
````

````
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.70, NixOS, 22.05 (Quokka), 22.05.3389.9cac4585028`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, nixos-unstable"`
 - channels(christoph): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ````
