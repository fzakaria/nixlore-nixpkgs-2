From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: use one line per IP in /etc/hosts
Date: Mon, 12 Apr 2021 16:32:18 +0000
Message-ID: <119236.c817953654@nixpkgs.nixlore.dev>
In-Reply-To: <119236@nixpkgs.nixlore.dev>
References: <119236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119236#issuecomment-817953654
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having multiple lines for the same IP breaks glibc's gethostbyaddr.
```console
$ python3 -c 'import socket; print(socket.gethostbyaddr("::1"))'
('localhost', [], ['::1'])
```

That is actually expected, see #76542:
> nixos/tests/hostname: Also check that 127.0.0.1 and ::1 still resolve back to localhost as this is apparently required by some applications (see c578924)

IIRC I didn't like the current behaviour either and I'm open to changing it but that obviously requires careful consideration as it could cause many regressions (#76542 already caused more regressions than expected :o).

> After this change, hostname -f will
return localhost.

That should be fixable, e.g. if `/etc/hosts` looks like this (the canonical hostname / FQDN has to come first):
```
127.0.0.1 atuin.qyliss.net atuin localhost
::1 localhost atuin.qyliss.net atuin localhost
```

> Worse, this won't be caught by the "hostname" NixOS
test, because that installs inetutils, which comes with its own hostname
implementation that will override the default one.

Oh, that's bad :o

> So I'm not sure what to do here.

Yeah unfortunately these things are pretty difficult as the code and documentation around this is pretty outdated and it's easy to miss some consequences/regressions.

> It's important we make this change so
that /etc/hosts is actually valid, but we need to make hostname -f work
as well.

AFAIK `/etc/hosts` is already valid (just a bit strange), though IIRC I later discovered one hostname function that returned multiple matches due to it (maybe `localhost` and the FQDN for `127.0.0.1`/`::1`? - not sure anymore).
