From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nx-libs: 3.5.99.25 -> 3.5.99.26
Date: Mon, 08 Feb 2021 00:31:38 +0000
Message-ID: <112348.c774798836@nixpkgs.nixlore.dev>
In-Reply-To: <112348@nixpkgs.nixlore.dev>
References: <112348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112348#issuecomment-774798836
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112348` at d890c17a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- nx-libs <https://gist.github.com/d9995d123ea38c1510a473471bd066a1>
- x11docker <https://gist.github.com/a0c2a2329352484c6d5aad094a615652>
- x2goclient <https://gist.github.com/fa064c3db43121896d22a974d07a22cb>
- x2goserver <https://gist.github.com/6b17dceb583ced60b355832f8896f97e>

  6 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/remote/x2goclient/default.nix:14:3:
```
   |
14 |   buildInputs = [ cups libssh libXpm nx-libs openldap openssh
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/virtualization/x11docker/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/X11/nx-libs/default.nix:33:3:
```
   |
33 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/remote/x2goclient/default.nix:36:5:
```
   |
36 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/remote/x2goserver/default.nix:90:5:
```
   |
90 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/X11/nx-libs/default.nix:44:5:
```
   |
44 |     license = lib.licenses.gpl2;
   |     ^
```
