From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] glibc: 2.31 -> 2.32
Date: Tue, 11 Aug 2020 19:46:32 +0000
Message-ID: <95089.c672236087@nixpkgs.nixlore.dev>
In-Reply-To: <95089@nixpkgs.nixlore.dev>
References: <95089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95089#issuecomment-672236087
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From a previous glance at the announcement, we're still passing two --enable-obsolete-* flags that should be gone now. That also means those parts will be gone, but hopefully noone has been using them anymore.

Well, unfortunately there are some packages using those. Some packages can be fixed by simply adding `libtirpc` (and for `rpcgen` we can use `rpcsvc-proto` which I packaged on this branch), however there are some packages that don't work with this and need fixed like this:

``` nix
mkDerivation {
  /* ... */
  
  NIX_CFLAGS_COMPILE = [ "-I${libtirpc.dev}/include/tirpc" ];
  NIX_LDFLAGS = [ "-ltirpc" ];
}
```

I added a note to the OP to remind myself to mention this in the release-notes.
