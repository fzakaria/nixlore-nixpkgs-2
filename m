From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zig 0.10.1: SIGILL on SSE4a instruction insertq
Date: Sat, 04 Feb 2023 03:02:23 +0000
Message-ID: <214356.c1416643076@nixpkgs.nixlore.dev>
In-Reply-To: <214356@nixpkgs.nixlore.dev>
References: <214356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214356#issuecomment-1416643076
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I hit this too. I'm on NixOS Unstable and I keep getting `Illegal instruction     (core dumped)` when trying to compile Zig projects with 0.10.1.

On my laptop with an Intel processor (i5-1135G7), `lscpu | grep sse4` doesn't seem to show matches for `sse4a`.

Trying to build a package like ` (river.override { xwaylandSupport = false; })` gives me the following build log:
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/5qlxxp9vmfi64bwc3xbk57mzg90yzwy2-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "buildPhase" }
building
no Makefile or custom buildPhase, doing nothing
@nix { "action": "setPhase", "phase": "installPhase" }
installing
/nix/store/3yfs41f4b60jya2gk6xikx4s97zsxjr0-stdenv-linux/setup: line 1574:    22 Illegal instruction     (core dumped) zig build -Drelease-safe -Dcpu=baseline -Dman-pages --prefix $out install
```
The substitute from the repo works fine.
