From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Mon, 23 Aug 2021 18:36:59 +0000
Message-ID: <133984.c904015695@nixpkgs.nixlore.dev>
In-Reply-To: <133984@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#issuecomment-904015695
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a revamping of `services.redis` to support per-application `redis-server` as it's supposed to be used since Redis databases are only mere key prefixes without any configuration or ACL of their own.
I'm trying to [push upstream](https://lists.sr.ht/~sircmpwn/sr.ht-dev/%3C20210823170053.1485245-1-julm%2Bsrht%40sourcephile.fr%3E) some support for using Unix sockets with `redis-server`.
The rest of the diff is mostly options to configure Celery (the Python library used by Sourcehut to manage webhooks and other stuffs like `listssrht-process`), and a better integration of `listssrht-lmtp` into `postfix` (AFAIU some work will have to me done upstream to avoid [backscattering](http://www.postfix.org/BACKSCATTER_README.html#random)).
