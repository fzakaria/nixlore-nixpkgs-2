From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoconf: missing runtime dependency on /bin/sed, /bin/expr, basename,...
Date: Mon, 13 Sep 2021 04:48:37 +0000
Message-ID: <137360.c917838037@nixpkgs.nixlore.dev>
In-Reply-To: <137360@nixpkgs.nixlore.dev>
References: <137360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137360#issuecomment-917838037
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> since autoconf should always be used in nix-shell, so with what stdenv provides in the $PATH, we could eschew potential bootstrapping issues by replacing `/bin/sed` by `sed` etc.

While you're working on this, I learned something in the last few weeks that might be relevant ( maybe not ). `autoconf` is written such that the scripts it generates with `autom4te` using the `m4sh` macros may become runtime dependent on these programs as well. In theory very few projects actually install things that include `m4sugar` or `m4sh`; but I know some do. Similarly `libtool` is runtime dependent on the absolute path of `sed` used during its build ( I'm not sure if this is handled currently ).

I searched over all of the `autom4te` files that are packaged with `autotools`; and from what I can tell `share/aclocal/libtool.m4` is the only file which attempts to find `sed` at `/bin/sed` ( on my copy it's line 8238 ). This works by hard coding the absolute path to `sed` into `libtool` - this will cause `autoconf` to depend on "out of scope" paths. This would only occur in cases where the user explicitly has `PATH=/bin:...` ( which I suspect is common outside of NixOS environments ) so its not surprising that this wasn't detected earlier.

My recommendation is to actually focus a patch on `autom4te` and `autoconf` by wrapping them explicitly to purify `PATH` and `ACLOCAL_PATH` which may contain `.m4` files with uncontrolled inputs. Wrapping `autom4te` in particular is important because it is often called to generate scripts that may be installed.
