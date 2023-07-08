From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajit: add option for static build
Date: Sat, 08 Jul 2023 21:10:28 +0000
Message-ID: <242251.c1627492418@nixpkgs.nixlore.dev>
In-Reply-To: <242251@nixpkgs.nixlore.dev>
References: <242251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242251#issuecomment-1627492418
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For static builds we have a special package set with `pkgsStatic`.
So to build luajit statically, one would build `pkgsStatic.luajit`.

Currently this fails, but if we just add this line:

```nix
++ lib.optional stdenv.hostPlatform.isStatic [ "BUILDMODE=static" ];
```

then it builds. This way you dont need to introduce a new argument.
Be aware, that `pkgsStatic` uses musl instead of glibc, in case that matters to you.
