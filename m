From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Textadept 11.1
Date: Mon, 08 Mar 2021 04:43:47 +0000
Message-ID: <115378.c792457936@nixpkgs.nixlore.dev>
In-Reply-To: <115378@nixpkgs.nixlore.dev>
References: <115378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115378#issuecomment-792457936
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115378` at 66c0047a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- textadept11 <https://gist.github.com/a13894c41b3db91209739cbd145cb440>

  4 suggestions:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`makeFlags` cannot contain spaces, please use `makeFlagsArray` in Bash.

Near pkgs/applications/editors/textadept/11/default.nix:42:3:
```
   |
42 |   makeFlags = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/editors/textadept/11/default.nix:8:3:
```
  |
8 |   buildInputs = [
  |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

zip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/editors/textadept/11/default.nix:8:3:
```
  |
8 |   buildInputs = [
  |   ^
```
- warning: unused-argument

Unused argument: `fetchhg`.
Near pkgs/applications/editors/textadept/11/default.nix:1:16:
```
  |
1 | { lib, stdenv, fetchhg, fetchFromGitHub, fetchurl, gtk2, glib, pkg-config, unzip, ncurses, zip }:
  |                ^
```
