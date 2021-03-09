From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: place config.h to the right place
Date: Tue, 09 Mar 2021 16:17:05 +0000
Message-ID: <115538.c794108727@nixpkgs.nixlore.dev>
In-Reply-To: <115538@nixpkgs.nixlore.dev>
References: <115538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115538#issuecomment-794108727
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115538` at 3576e0d4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- haka <https://gist.github.com/7305c113295450f59bbceb75482fa333>
- ostinato <https://gist.github.com/c4c64908bbfc6c238c84315870fc2528>
- wireshark <https://gist.github.com/10d4dababbb00551ef74d8972db1a499> (wireshark-qt)

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/sniffers/wireshark/default.nix:40:3:
```
   |
40 |   buildInputs = [
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/sniffers/wireshark/default.nix:99:5:
```
   |
99 |     license = licenses.gpl2;
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/networking/sniffers/wireshark/default.nix:3:33:
```
  |
3 | , libssh, nghttp2, zlib, cmake, fetchpatch, makeWrapper
  |                                 ^
```
--------

Result of `nixpkgs-review pr 115538` at 3576e0d4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- ostinato <https://gist.github.com/dcfad06095c67e765473ebc6bf105888>
- wireshark <https://gist.github.com/4321b50f1f30c739bb8fa24957f21e03> (wireshark-qt)

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/sniffers/wireshark/default.nix:40:3:
```
   |
40 |   buildInputs = [
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/sniffers/wireshark/default.nix:99:5:
```
   |
99 |     license = licenses.gpl2;
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/networking/sniffers/wireshark/default.nix:3:33:
```
  |
3 | , libssh, nghttp2, zlib, cmake, fetchpatch, makeWrapper
  |                                 ^
```
