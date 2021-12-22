From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] boost: default to boost 1.77 and refactor
Date: Wed, 22 Dec 2021 08:06:05 +0000
Message-ID: <138309.c999366505@nixpkgs.nixlore.dev>
In-Reply-To: <138309@nixpkgs.nixlore.dev>
References: <138309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138309#issuecomment-999366505
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`arc_unpacker` now fails it's own tests in `staging-next`. Bisected down to eca50883fc25ecc4b27a9ec3e694f261bba2f21e  `boost: default to boost 1.77`:

```
$ nix build -f. arc_unpacker -L
...
arc_unpacker-unstable> /build/source/tests/dec/cat_system/int_archive_decoder_test.cc:38
arc_unpacker-unstable> ...............................................................................
arc_unpacker-unstable> /build/source/tests/test_support/decoder_support.cc:35: FAILED:
arc_unpacker-unstable>   {Unknown expression after the reported line}
arc_unpacker-unstable> due to unexpected exception with message:
arc_unpacker-unstable>   Premature end of file
```
