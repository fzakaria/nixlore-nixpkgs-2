From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty leaks packages into system environment
Date: Mon, 09 May 2022 02:22:00 +0000
Message-ID: <171972.c1120567118@nixpkgs.nixlore.dev>
In-Reply-To: <171972@nixpkgs.nixlore.dev>
References: <171972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171972#issuecomment-1120567118
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's unfortunate that building a form of transient path isn't really possible with a var like `TRANSIENT_PATH`, otherwise that would be highly convenient.

Though, I've had a thought: When using a wrapper, would it be possible to format the additions to `PATH` in such a way that it is easily removed through something in a shell's init script (or if you want to clean it before running a process, using some sort of helper script), like with an ignored keyword that is included in that part of the `PATH`.

I'm not sure how practical it would be, if at all, but something like `/nix/store/XXX-thing/bin -> /nix/store/wrapped-XXX-thing/bin`, and since the `wrapped-` prefix is special, it would be filtered out. Then a script could remove the wrapped paths.
