From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphene-hardened-malloc: 2 -> 6
Date: Tue, 09 Mar 2021 21:57:45 +0000
Message-ID: <115546.c794511390@nixpkgs.nixlore.dev>
In-Reply-To: <115546@nixpkgs.nixlore.dev>
References: <115546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115546#issuecomment-794511390
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like it's https://github.com/NixOS/nixpkgs/blob/909a4ba5fe89fe865f8321ba6cfb5a4350e6ea59/nixos/tests/hardened.nix#L40 failing to build, complaining that

```
/nix/store/cp1sa3xxvl71cypiinw2c62i5s33chlr-binutils-2.35.1/bin/ld: cannot find -lhardened_malloc
```

If you look at the changes in upstream between versions 2 and 6, the `test/simple-memory-corruption/` directory seems to have had a number of changes, notably https://github.com/GrapheneOS/hardened_malloc/commit/195bc8c92a0ab2c9c5f39e40cd0cfe4738e9f855, which among other things adds the `-lhardened_malloc` flag in question. I'm guessing here upstream decided to now explicitly link these tests against the hardened malloc lib. Which is a problem for the way the nixos hardened tests try to build/use them because we don't supply them with a built hardened_malloc lib here, instead building them as bare c programs which we will then `LD_PRELOAD` the separately-built hardened_malloc into.

I say this as someone who doesn't know much about the nixos hardened tests, I'm just saying what I see.

You could try patching out that new `-lhardened_malloc` line in `test/simple-memory-corruption/Makefile` when built from the nixos tests?
