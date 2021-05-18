From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moc: always use newest ffmpeg
Date: Tue, 18 May 2021 10:59:35 +0000
Message-ID: <123486.c843072362@nixpkgs.nixlore.dev>
In-Reply-To: <123486@nixpkgs.nixlore.dev>
References: <123486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123486#issuecomment-843072362
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123486` at 2148b9ef run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- moc
- tests.trivial

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/moc/default.nix:100:5:
```
    |
100 |     license = licenses.gpl2;
    |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/audio/moc/default.nix:48:3:
```
   |
48 |   buildInputs = [ ncurses db popt libtool ]
   |   ^
```
--------

Result of `nixpkgs-review pr 123486` at 2148b9ef run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- moc
