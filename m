From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solanum: use older autoreconfHook & support parallel building
Date: Sun, 03 Jan 2021 18:31:22 +0000
Message-ID: <108330.c753658130@nixpkgs.nixlore.dev>
In-Reply-To: <108330@nixpkgs.nixlore.dev>
References: <108330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108330#issuecomment-753658130
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> WARNING: Unable to access logfile test - access to parent directory . failed: Permission denied

Yep, the moment I gave it a working location to put its log file it stopped segfaulting in on me.

```
❯ ./solanum -logfile /tmp -foreground
  notice: starting solanum-1.0-dev ...
  notice: librb version: unknown - OpenSSL: compiled 0x1010109f, library OpenSSL 1.1.1i  8 Dec 2020
  notice: Failed in reading configuration file /nix/store/diwcqvm5mw6caq6yqdyb5m1mbq6y95m4-solanum-unstable-2020-12-14/etc/ircd.conf, aborting
  notice: FATAL: No such file or directory /nix/store/diwcqvm5mw6caq6yqdyb5m1mbq6y95m4-solanum-unstable-2020-12-14/etc/ircd.conf
```

I haven't looked into configuration yet, so large parts of it are untested.
