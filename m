From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dumb-init: fix musl
Date: Tue, 10 Jan 2023 01:24:48 +0000
Message-ID: <206434.c1376593168@nixpkgs.nixlore.dev>
In-Reply-To: <206434@nixpkgs.nixlore.dev>
References: <206434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206434#issuecomment-1376593168
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dumb-init` has -static hardcoded in Makefile:

https://github.com/Yelp/dumb-init/blob/master/Makefile#L2

I suppose this will do:

```
  postPatch = lib.optionalString (!stdenv.hostPlatform.isStatic) ''
    substituteInPlace Makefile --replace "-static" ""
  '';

  buildInputs = lib.optionals (!stdenv.hostPlatform.isMusl) (if stdenv.hostPlatform.isStatic then [ glibc.static ] else [ glibc ]);
```

Opened PR at https://github.com/NixOS/nixpkgs/pull/210030
