From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install LaTeX with doc: collision dvipdfmx
Date: Mon, 02 May 2022 16:47:44 +0000
Message-ID: <171230.c1115113106@nixpkgs.nixlore.dev>
In-Reply-To: <171230@nixpkgs.nixlore.dev>
References: <171230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171230#issuecomment-1115113106
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So basically two packages (texlive and dvipdfmx) provide the same man page for dvipdfmx, right?

Note that as a workaround, one can do:
```
    ((texlive.combine {
      inherit (texlive) scheme-full;
      pkgFilter = pkg: lib.elem pkg.tlType [ "run" "bin" "doc" ];
    }).override (args: { ignoreCollisions = true; }))
```
to ignore collisions.
