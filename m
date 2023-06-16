From: "matleborgne" <matleborgne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: "coreutils" options not recognized for "du" and "ls" --block-size command
Date: Fri, 16 Jun 2023 08:54:55 +0000
Message-ID: <237975.c1594350351@nixpkgs.nixlore.dev>
In-Reply-To: <237975@nixpkgs.nixlore.dev>
References: <237975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237975#issuecomment-1594350351
X-GitHub-Login: matleborgne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are the output (same for **du** and **ls**)

Outside nix-shell
```console
[user@system:~]$realpath "$(command -v du)"
/nix/store/a337cxw655v0pjq9cpi8f0w36grib2m5-busybox-1.36.1/bin/busybox
```

Inside nix-shell
```console
[user@system:~]$realpath "$(command -v du)"
/nix/store/ahkfdxq8mcpsb5kvdvgqr1wv8zjngbh4-coreutils-9.1/bin/coreutils
```

I also have a strange result : when I do `nix-shell -p busybox`, then `du -BMB` works.
So the problem does not come from busybox itself.

I also thought it could come from my shell aliases, so I tried with bash, fish, sh, and ash, but no, this is not the problem either.
