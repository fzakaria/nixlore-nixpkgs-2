From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydra-unstable: add missing perl deps
Date: Wed, 11 Aug 2021 11:07:40 +0000
Message-ID: <133482.c896735242@nixpkgs.nixlore.dev>
In-Reply-To: <133482@nixpkgs.nixlore.dev>
References: <133482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133482#issuecomment-896735242
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose something like
```
      # perl5.32.1-Hash-SharedMem> t/octet.t .......... 1/756 can't open shared hash /private/tmp/nix-build-perl5.32.1-Hash-SharedMem-0.005.drv-0/rA5cK5erwN/t3foo: Illegal byte sequence at t/octet.t line 695.
      doCheck = !stdenv.isDarwin;
```

Here is the source for the failing test
https://metacpan.org/release/ZEFRAM/Hash-SharedMem-0.005/source/t/octet.t#L695
I don't see anything that jumps out. With that and the proposed fix, this builds.
