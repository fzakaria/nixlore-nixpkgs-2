From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Wed, 03 Nov 2021 12:04:52 +0000
Message-ID: <133984.c958966614@nixpkgs.nixlore.dev>
In-Reply-To: <133984@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#issuecomment-958966614
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [X] Fix `OnCalendar` of `gitsrht-periodic` and `hgsrht-periodic`: `"20min"` was not a correct syntax there.
- [X] Fix `post-update-script` integration: it's `sshd.service` which needs it, not `gitsrht.service`. Moreover, because we have to wrap `gitsrht-update-hook` to access `sourcehut`'s `config.ini` (sic) the `hooks/stage-3` needs a hack (exporting a custom environment variable `STAGE3`) because bash does not preserve `$0` when used as a script, example:
```console
$ echo -e '#!/usr/bin/env bash\necho $0' | install -m 750 /dev/stdin test.sh
$ bash -c 'exec -a toto ./test.sh'
/home/julm/test.sh
```
In that example, one would expect `$0` to be `toto` instead of `/home/julm/test.sh`.
I've also increased the tracing (`set -x`) of those `git` hooks to help future debugging.

~**If you were previously testing this PR**, be aware that this change requires to delete/re-create your repositories, or manually overwrite the `/var/lib/sourcehut/gitsrht/repos/~*/*/hooks/{pre-receive,update,post-update}` symlinks that must now point to `/usr/bin/gitsrht-update-hook` instead of `/var/lib/sourcehut/gitsrht/bin/post-update-script`:~
```bash
for h in /var/lib/sourcehut/gitsrht/repos/~*/*/hooks/{pre-receive,update,post-update}; \
do ln -fns /usr/bin/gitsrht-update-hook $h; done
```
EDIT: it's now done in `gitsrht.service`'s `preStart`.
