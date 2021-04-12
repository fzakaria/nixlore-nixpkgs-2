From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: use one line per IP in /etc/hosts
Date: Mon, 12 Apr 2021 16:54:03 +0000
Message-ID: <119236.c817968654@nixpkgs.nixlore.dev>
In-Reply-To: <119236@nixpkgs.nixlore.dev>
References: <119236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119236#issuecomment-817968654
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos

>> Having multiple lines for the same IP breaks glibc's gethostbyaddr.
> ```console
> $ python3 -c 'import socket; print(socket.gethostbyaddr("::1"))'
> ('localhost', [], ['::1'])
> ```
>
> That is actually expected, see #76542:

Maybe I'm missing something in #76542, but it seems to be that it's
about making sure that ::1's canonical hostname is always localhost.  I
do not propose changing this.  I just want the FQDN and hostname to show
up as aliases.  Are you saying it's intentional that they don't?

>> After this change, hostname -f will return localhost.
>
> That should be fixable, e.g. if `/etc/hosts` looks like this (the canonical hostname / FQDN has to come first):
> ```
> 127.0.0.1 atuin.qyliss.net atuin localhost
> ::1 localhost atuin.qyliss.net atuin localhost
> ```

Wouldn't that reintroduce the problems #76542 was trying to fix?  The
other two distros I've looked at (Debian and Void) also make localhost
the canonical name for 127.0.0.1 FWIW.

>> It's important we make this change so that /etc/hosts is actually
>> valid, but we need to make hostname -f work as well.
>
> AFAIK `/etc/hosts` is already valid (just a bit strange), though IIRC
> I later discovered one hostname function that returned multiple
> matches due to it (maybe `localhost` and the FQDN for
> `127.0.0.1`/`::1`? - not sure anymore).

I read the man page I quoted earlier as saying that it's invalid, but
there's definitely some ambiguity.
