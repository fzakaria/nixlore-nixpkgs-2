From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs:octaveFull: darwin fixes
Date: Sun, 25 Jul 2021 21:31:05 +0000
Message-ID: <131379.c886260431@nixpkgs.nixlore.dev>
In-Reply-To: <131379@nixpkgs.nixlore.dev>
References: <131379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131379#issuecomment-886260431
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @hexagonal-sun , it looks like it's clang 7.1.0, which is a lot older:

```
nix-repl> portaudio.stdenv.cc
«derivation /nix/store/ahd0izfk7fsc79rv3hjcxsry6c46hj4c-clang-wrapper-7.1.0.drv»
```

I don't use Darwin very much myself, so this was a bit of a drive-by change, but from a brief look it seems that aarch64 Darwin uses a much newer version of llvm/clang than x86_64?  https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/darwin/default.nix#L7

Looks like we should at least make this conditional on aarch64 (I can make this change if you agree), but naively it seems odd that the clang version is so old on x86_64, even if it's not the latest and greatest now.
