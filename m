From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `error: executing 'git': No such file or directory` when executing `nixos-rebuild switch` with `doas`
Date: Thu, 24 Aug 2023 22:36:29 +0000
Message-ID: <251254.c1692502712@nixpkgs.nixlore.dev>
In-Reply-To: <251254@nixpkgs.nixlore.dev>
References: <251254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251254#issuecomment-1692502712
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`doas echo $PATH` is working because your shell substitutes `$PATH` before `doas` runs `echo`. A more indicative test would be `doas sh -c 'echo $PATH'` (the single quotes are important) and see if that returns what you'd expect.

Does it work if you move `git` to your system config rather than your user's config?
