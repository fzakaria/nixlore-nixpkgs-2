From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Bug]: `pkgs.man` is attempting to output bold characters even when its output is not a tty
Date: Sun, 13 Nov 2022 16:27:27 +0000
Message-ID: <200753.c1312769760@nixpkgs.nixlore.dev>
In-Reply-To: <200753@nixpkgs.nixlore.dev>
References: <200753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200753#issuecomment-1312769760
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the issue is that `man` requires `col` to strip the bold characters (indeed, a workaround to the problem is to use something like `man foo | col -b | grep ...`), see around line 140 (near `MAN_KEEP_FORMATTING`) in `src/man.c`. However, `col` is not available in the build environment of `man-db` (as witnessed by the configure output).

However, adding `util-linux`, which provides `col`, to the `buildInputs` of `man-db` results in an infinite recursion (`error: infinite recursion encountered`).
