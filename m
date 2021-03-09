From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gambit: refactor
Date: Tue, 09 Mar 2021 22:55:06 +0000
Message-ID: <113405.c794569258@nixpkgs.nixlore.dev>
In-Reply-To: <113405@nixpkgs.nixlore.dev>
References: <113405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113405#issuecomment-794569258
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTR, this PR introduced a big regression by dropping the full path from the CC variables saved in Gambit, causing non-hermetic calls from Gambit to the wrong CC from $PATH, when it should have been using the same CC as it was compiled with. This works:
```
  export CC=${gccStdenv.cc.targetPrefix}/bin/gcc
```
Of course, it won't work in case of cross-compilation, since in that case, the `CC` on the target platform will *not* be the same as the `CC` to compile Gambit itself. I have no idea how nixpkgs deals with toolchain bootstrap, but special magic will be required here, too.
