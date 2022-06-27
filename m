From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix replaceStdenv evaluation: avoid infinite recursion
Date: Mon, 27 Jun 2022 17:42:35 +0000
Message-ID: <144747.c1167667609@nixpkgs.nixlore.dev>
In-Reply-To: <144747@nixpkgs.nixlore.dev>
References: <144747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144747#issuecomment-1167667609
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really sure about this, hopefully someone else can weigh in.

I tried to make a more minimal example like this:

```
import ./. {
  config = {
    replaceStdenv = { pkgs }: pkgs.clang11Stdenv;
  };
}
```

and building with `nix-build ./replaceStdenv.nix -A zlib`, but that just works fine (no infinite recursion). Same with gcc6Stdenv, clang6Stdenv.

I'm assuming that you can resolve the infinite recursion inside your own built stdenv rather than have to rely on the changes you made. But I might be totally off here.
