From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] imake: do not skip Linux* vendor definitions
Date: Tue, 24 Aug 2021 20:45:34 +0000
Message-ID: <135414.c904961856@nixpkgs.nixlore.dev>
In-Reply-To: <135414@nixpkgs.nixlore.dev>
References: <135414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135414#issuecomment-904961856
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a combinations of side-effects of leaking `xorg-cf-files`'s store paths and unmodified `CONFDIR`:

```
Makefile:        ETCX11DIR = /etc/X11
Makefile:          CONFDIR = $(ETCX11DIR)
Makefile:           LIBDIR = /nix/store/jbm58kymjv0v7ydbn87i2fqbzcd9wlza-xorg-cf-files-1.0.7/lib/X11`
```

`ETCX11DIR` or `CONFDIR` should be directly overridable.

`LIBDIR` leaks out of `xorg-cf-files` by hardcoding `ProjectRoot`:

```
site.def.in:#ifndef ProjectRoot
site.def.in:#define ProjectRoot @prefix@

X11.tmpl:#  define LibDir Concat(ProjectRoot,/lib/X11)
```

Let's override `LIBDIR` in leaf files.
