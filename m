From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pyunbound: 1.9.3 -> 1.13.1 and fix build
Date: Thu, 05 Aug 2021 20:06:13 +0000
Message-ID: <132811.c893762031@nixpkgs.nixlore.dev>
In-Reply-To: <132811@nixpkgs.nixlore.dev>
References: <132811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132811#issuecomment-893762031
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132811` at 5fe5522a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pyunbound
- python39Packages.pyunbound

--------

Result of `nixpkgs-review pr 132811` at 5fe5522a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- hash-slinger
- python38Packages.pyunbound
- python39Packages.pyunbound

  6 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

swig is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/networking/unbound/python.nix:14:3:
```
   |
14 |   buildInputs = [ openssl expat libevent swig python ];
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/networking/unbound/python.nix:16:3:
```
   |
16 |   patchPhase = ''substituteInPlace Makefile.in \
   |   ^
```
- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`configureFlags` cannot contain spaces, please use `configureFlagsArray` in Bash.

Near pkgs/tools/networking/unbound/python.nix:23:3:
```
   |
23 |   configureFlags = [
   |   ^
```
- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`installFlags` cannot contain spaces, please use `installFlagsArray` in Bash.

Near pkgs/tools/networking/unbound/python.nix:44:3:
```
   |
44 |   installFlags = [ "configfile=\${out}/etc/unbound/unbound.conf pyunbound-install lib" ];
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'libdir=\'/build/unbound-1.13.1/lib/python3.9/site-packages\'' doesn't match anything in file '_unbound.la'
Near pkgs/tools/networking/unbound/python.nix:58:0:
```
   |
58 |     description = "Python library for Unbound, the validating, recursive, and caching DNS resolver";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'libdir=\'/build/unbound-1.13.1/lib/python3.8/site-packages\'' doesn't match anything in file '_unbound.la'
Near pkgs/tools/networking/unbound/python.nix:58:0:
```
   |
58 |     description = "Python library for Unbound, the validating, recursive, and caching DNS resolver";
   | ^
```
