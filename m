From: "ralismark" <ralismark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNU parallel sem command does not work, behaves like parallel
Date: Mon, 03 Apr 2023 07:58:05 +0000
Message-ID: <184439.c1493853038@nixpkgs.nixlore.dev>
In-Reply-To: <184439@nixpkgs.nixlore.dev>
References: <184439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184439#issuecomment-1493853038
X-GitHub-Login: ralismark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be because the `exec -a "$0" ".../.parallel-wrapped" "$@"` at the end of the wrapper doesn't correctly set $0 in .parallel-wrapped (a perl script) -- adding a `print "$0";` shows the path to .parallel-wrapped, not sem.

Guessing this is because on non-Nix, `sem` is a symlink to the script and so the perl interpreter uses the sem symlink as the path of the script for \$0. I think something where you explicitly invoke the interpreter e.g. `exec -a "$0" perl .../.parallel-wrapped "$@"` works, but this also seems to be a known problem with makeWrapper:

- https://github.com/NixOS/nixpkgs/issues/150841

Using `makeBinaryWrapper` doesn't seem to help, and I'm not really sure why...
