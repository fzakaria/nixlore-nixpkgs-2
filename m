From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Theano package not working once installed
Date: Sat, 27 Jun 2020 05:52:21 +0000
Message-ID: <91431.c650500554@nixpkgs.nixlore.dev>
In-Reply-To: <91431@nixpkgs.nixlore.dev>
References: <91431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91431#issuecomment-650500554
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes indeed. The issue, as noted in that thread, is that `nix-shell` sets
```
TMP=/run/user/<uid>
TMPDIR=/run/user/<uid>
TEMP=/run/user/<uid>
TEMPDIR=/run/user/<uid>
```
while [the build support wrapper](../blob/master/pkgs/build-support/wrapper-common/utils.bash#L73) assumes temporary directories are under `/tmp`. Unsetting these temporary environment variables before running python should address this.

A better long term solution though would be if the build support wrapper used the value of `$TMP` (if set) instead of just always assuming `/tmp`. I think changing the line linked to above from
```
        "${p:0:4}" != "/tmp" -a \
```
to
```
        "${p:0:${#TMP}${TMP:-4}}" != "$TMP${TMP:-/tmp}" -a \
```
would likely do the trick. The issue would be that it would likely require a mass rebuild.
