From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeBinaryWrapper: create binary wrappers
Date: Sun, 16 Aug 2020 10:24:45 +0000
Message-ID: <95569.c674508806@nixpkgs.nixlore.dev>
In-Reply-To: <95569@nixpkgs.nixlore.dev>
References: <95569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95569#issuecomment-674508806
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I understand that `makeBinaryWrapper` is a shell command that should be accessible just like `makeWrapper` and `wrapProgram`. If so, the whole design looks too complicated to me, at least for the purpose of declarative wrappers' current POC design (https://github.com/NixOS/nixpkgs/pull/85103).

There, I calculated the arguments to `makeWrapper`, but a significant part of the whole idea is to create a **separate derivation** of a wrapper that will call the unwrapped executable from it's original drv. What if we'd implement / integrate this binary wrapper creator as a Nix builder, and not as a shell command available during a build? It should make your life easier since you could read and write the JSON wrap data via Nix and not Python (assuming I figured out your design). Plus, it should enable you to construct the Nim code or whatever you'd choose to be compiled as the wrapper, via Nix replacement during build.

Please note that another significant advantage of using a separate derivation (examples include https://github.com/NixOS/nixpkgs/pull/88620 & https://github.com/NixOS/nixpkgs/pull/88110) for a wrapper is the reduce of rebuilds due to a request to change the environment.

I also think we should be able to get along with C as the language with which we'll compile the wrapper - that's more minimal but considering most of us have `stdenv` in our closure and we don't have Nim, it may come about quicker to edit wrapper derivations if building them only requires `stdenv`.

What I imagine as a binary wrapper creator, is a Nix builder that writes during build a super dumb C program with env vars given by a Nix. Super roughly:

```nix
let
  # overly simplified
  env.NIX_PYTHONPATH = "$out/${python.sitePackages}";
in
  buildCommand = ''
    echo 'setenv("NIX_PYTHONPATH", ${env.NIX_PYTHONPATH})' > wrapper.c
    echo 'exec("${placeholder "out"}/bin/.unwrapped")' > wrapper.c
    gcc wrapper.c -o $out/bin/wrapper
  '';
```

EDIT1: Edited nix expression to be a bit more real.
EDIT2: Naturally, for more complex env settings such as what `--prefix` implements, a bit more complex `getenv` and then `setenv` should be used I guess...
