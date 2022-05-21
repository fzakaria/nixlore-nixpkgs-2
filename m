From: "demonbane" <demonbane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Byobu doesn't work
Date: Sat, 21 May 2022 19:43:23 +0000
Message-ID: <131353.c1133758289@nixpkgs.nixlore.dev>
In-Reply-To: <131353@nixpkgs.nixlore.dev>
References: <131353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131353#issuecomment-1133758289
X-GitHub-Login: demonbane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even when running `.byobu-launch` it still doesn't work. The issue seems to be that `.byobu-launch` doesn't think it's an interactive shell, so the final `case $- in` doesn't find a match for `*i*` and proceeds to exit. I've found a temporary workaround for anyone else that runs into this for now:

1. If the `byobu-launch` line was added to `.profile`, remove it.
2. Modify the line in `.bash_profile` to source `.byobu-launch` instead of `byobu-launch`
3. Try logging in again and it should work this time

I suspect that the original line in `.profile` makes it into a non-interactive shell for whatever reason, while having it in `.bash_profile` doesn't?

This is the way I added to to my `.bash_profile` if you want to just copy and paste:
```
_byobu_sourced=1 . $(which .byobu-launch) 2>/dev/null || true
```
