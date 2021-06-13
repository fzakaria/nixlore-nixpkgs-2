From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filezilla: add wrapGAppsHook
Date: Sun, 13 Jun 2021 17:38:43 +0000
Message-ID: <126765.c860246135@nixpkgs.nixlore.dev>
In-Reply-To: <126765@nixpkgs.nixlore.dev>
References: <126765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126765#issuecomment-860246135
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126765` at e56ee06e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- filezilla

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/ftp/filezilla/default.nix:68:5:
```
   |
68 |     license = licenses.gpl2;
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

wrapGAppsHook is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/ftp/filezilla/default.nix:41:3:
```
   |
41 |   buildInputs = [
   |   ^
```
--------

Result of `nixpkgs-review pr 126765` at e56ee06e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- filezilla
