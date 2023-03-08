From: "kevinboulain" <kevinboulain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dovecot utilities not usable from Nix store; must be installed in /etc
Date: Wed, 08 Mar 2023 18:31:06 +0000
Message-ID: <158182.c1460662914@nixpkgs.nixlore.dev>
In-Reply-To: <158182@nixpkgs.nixlore.dev>
References: <158182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158182#issuecomment-1460662914
X-GitHub-Login: kevinboulain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW this also breaks [rootless](https://wiki.dovecot.org/HowTo/Rootless) setups. The server starts fine but any client will get disconnected immediately:
```
master: Info: Dovecot v2.3.20 (80a5ac675d) starting up for imap
imap-login: Error: imap-login(init): Fatal: opendir(/etc/dovecot/modules) failed: No such file or directory
master: Error: service(imap-login): command startup failed, throttling for 2.000 secs
imap-login: Fatal: master: service(imap-login): child 358212 returned error 89 (Fatal failure)
```

I don't have a good idea on how to fix that though.

The configure script has the [`--with-moduledir`](https://github.com/dovecot/core/blob/549873f84473f1dea7cd3002c302165a827aebc6/m4/dovecot.m4#L252) option so the patch could be removed. I guess it would also make overlays a bit easier to work with (but maybe it's just me, I couldn't figure out how to filter out the patch without porting over the list).
**EDIT**: it's not as simple as that, too bad.
